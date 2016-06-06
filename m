From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcde: fix flac bin output
Date: Mon, 06 Jun 2016 10:47:42 +0000
Message-ID: <16020.c223925956@nixpkgs.nixlore.dev>
In-Reply-To: <16020@nixpkgs.nixlore.dev>
References: <16020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16020#issuecomment-223925956
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather use `lib.makeBinPath [ pkgs.. ]` here instead of hardcoding the output names and appending `/bin` to them.
