From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Mon, 20 Apr 2020 12:36:49 +0000
Message-ID: <62314.c616524937@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-616524937
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a bunch of small changes:
- update ghdl to 0.37
- use pname
- quote homepage urls
- use https for homepage urls
- marked ghdl-llvm as unbroken (I was able to build it)
- change commit messages to fit contribution guidelines
