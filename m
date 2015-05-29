From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitolite-shell: No such file or directory
Date: Fri, 29 May 2015 16:03:59 +0000
Message-ID: <8020.c106857458@nixpkgs.nixlore.dev>
In-Reply-To: <8020@nixpkgs.nixlore.dev>
References: <8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8020#issuecomment-106857458
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah damn, i thought he wouldn't try to sign the key if you do not specify it.
Well, seems like you need to upgrade to v3.6.3 either through fixing your nixos-build errors or by installing gitolite v3.6.3 manually in /var/lib/gitolite.
