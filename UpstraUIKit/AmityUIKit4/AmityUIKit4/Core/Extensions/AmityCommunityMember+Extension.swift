//
//  AmityCommunityMember+Extension.swift
//  AmityUIKit4
//
//  Created by Zay Yar Htun on 1/30/24.
//

import Foundation
import AmitySDK

enum AmityCommunityRole: String {
    /// Community moderator
    case communityModerator = "community-moderator"
    /// Standart member
    case member
    /// Community moderator.
    @available(*, deprecated, message: "Use communityModerator instead.")
    case moderator
}

extension AmityCommunityMember {
    
    var communityRoles: [AmityCommunityRole] {
        return roles.map { AmityCommunityRole(rawValue: $0) ?? .member }
    }

    var hasModeratorRole: Bool {
        return communityRoles.contains { $0 == .moderator || $0 == .communityModerator }
    }
}



enum GlobalUserRole: String {
  case superModerator = "super-moderator"
  case user
  case communityModerator = "community-moderator"
  case globalAdmin = "global-admin"
  case moderator
  case channelModerator = "channel-moderator"

  var isModeratorRole: Bool {
    switch self {
    case .user: false
    default: true
    }
  }
}

extension AmityUser {
  var isGlobalModerator: Bool {
    let globalUserRoles = self.roles.map { GlobalUserRole(rawValue: $0) ?? .user }
    return globalUserRoles.contains { $0.isModeratorRole }
  }
}
