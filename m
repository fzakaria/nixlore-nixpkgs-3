From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update mariadb to 10.2
Date: Mon, 29 May 2017 17:37:52 +0000
Message-ID: <26194.c304705830@nixpkgs.nixlore.dev>
In-Reply-To: <26194@nixpkgs.nixlore.dev>
References: <26194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26194#issuecomment-304705830
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know a better way to investigate this than to build with `--keep-failed` and grepping for the hashes to see what causes the reference cycles.
