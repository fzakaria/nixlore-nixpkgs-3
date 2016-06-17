From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper.sh complaints about impure path when /nix is a symlink
Date: Fri, 17 Jun 2016 22:01:30 +0000
Message-ID: <16298.c226891952@nixpkgs.nixlore.dev>
In-Reply-To: <16298@nixpkgs.nixlore.dev>
References: <16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16298#issuecomment-226891952
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Changing symlink to the bind mount fixed the problem for me, thanks! But still, since the symlinks are officially supported and the NIX_IGNORE_SYMLINK_STORE is documented, I think it should count as a bug...
