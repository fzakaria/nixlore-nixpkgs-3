From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Tue, 02 Jun 2020 23:41:48 +0000
Message-ID: <61424.c637863652@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-637863652
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is still important to me. However I don't know if it still occurs since I switched over to using `system.autoUpgrade.enable = true` instead of updating by hand. I just did a `nixos-rebuild switch` right now and didn't see the issue, but it was never 100% reproducible to begin with.
