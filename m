From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test (and switch) causes pam_mount to remount
Date: Sat, 14 Jan 2023 02:02:36 +0000
Message-ID: <44586.c1382632619@nixpkgs.nixlore.dev>
In-Reply-To: <44586@nixpkgs.nixlore.dev>
References: <44586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44586#issuecomment-1382632619
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, but it doesn't matter. The patch simply makes it not prompt for a password when the activation scripts tries to set up the mount, but as it's already there, you get the messages mentioned above, which is ok.
