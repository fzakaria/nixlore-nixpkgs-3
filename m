From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sat, 18 Apr 2020 16:30:02 +0000
Message-ID: <62314.c615899305@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-615899305
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and squashed this. I built `gnat9` and `ghdl-mcode` once and `gnat6` a few times and did not encounter failures. I've marked `ghdl-llvm` as broken for now. I think this is ready to be merged.

@sylv-io I'd appreciate it if you could take over and find someone to merge this. I don't have much energy left to spend on this. I'll be around for questions.
