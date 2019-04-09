From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Tue, 09 Apr 2019 16:52:55 +0000
Message-ID: <49783.c481333269@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-481333269
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's anything actionable here - the nextcloud nixos module is limited by how Nextcloud (imperatively) manages its configuration.

The current state is properly documented in `services/web-apps/nextcloud.xml`, and we raised our concerns to upstream in https://github.com/nextcloud/server/issues/11075#issuecomment-439690749 - closing this issue, feel free to reopen if there's more to be done.
