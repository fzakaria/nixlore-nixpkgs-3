From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Mon, 10 Apr 2017 20:10:03 +0000
Message-ID: <24707.c293064349@nixpkgs.nixlore.dev>
In-Reply-To: <24707@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707#issuecomment-293064349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we can do something like this.  If so, I'd personally prefer if the comment was less verbose, e.g. two lines &ndash; I see no use in copying too much information in there when people can easily find it in the manual.

Also, we might instead consider something like the line suggested on ML: `environment.etc.nixos-orig.source = ./.;`.
