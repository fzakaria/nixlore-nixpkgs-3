From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Tue, 14 Jun 2016 09:21:51 +0000
Message-ID: <16207.c225826307@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-225826307
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat no, I think you solved it! If I include clisp to my systemPackages, it works. I bet xindy could not find clisp when running.

P.S.: You could use `xindy -V` instead of `--help` to check if it works.
