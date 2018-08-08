From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Wed, 08 Aug 2018 10:59:50 +0000
Message-ID: <39792.c411367946@nixpkgs.nixlore.dev>
In-Reply-To: <39792@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#issuecomment-411367946
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @peterhoeg I had a few problems with permission, sometimes it worked, sometimes it didn't. (See https://github.com/NixOS/nixpkgs/issues/39386)

You also have to copy over the UEFI files for fwupd manually, and remove them after the update has finished.

I did a successful FW upgrade on an older version on my Dell laptop a few months ago so it should work in principal.
