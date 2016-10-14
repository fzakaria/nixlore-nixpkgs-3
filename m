From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel vanished
Date: Fri, 14 Oct 2016 07:36:39 +0000
Message-ID: <18914.c253730440@nixpkgs.nixlore.dev>
In-Reply-To: <18914@nixpkgs.nixlore.dev>
References: <18914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18914#issuecomment-253730440
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `system.autoUpgrade` running nightly, yet my `nixos-version` seems to have been stuck at adfcc2d9531e78bf6a9e3b56e2f4fc873cb3d87b for multiple weeks. Does `system.autoUpgrade` do something different from `nix-channel --update` such that it wouldn't update?

(Edit: I've repeatedly run `nixos-rebuild switch` in that time, so I wouldn't think that the lack of updates is caused by errors in my NixOS configuration.)
