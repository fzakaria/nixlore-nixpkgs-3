From: "jt0w" <jt0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Fri, 27 Dec 2024 14:46:38 +0000
Message-ID: <57780.c2563768515@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2563768515
X-GitHub-Login: jt0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I Had the same issue. ```rm -rf ~/.cache/fontconfig/``` fixed it, but it would be nice if nix would do that automatically or would at least give a warning because it took me some time to figure it out.
