From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Tue, 04 Feb 2020 11:01:24 +0000
Message-ID: <65275.c581854767@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-581854767
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The topic of how to do language package managers came up in #78810 again. 

@Mic92 described another issue that was not considered here, which is time and memory required for evaluating nixpkgs (like when doing nix-review). 

I am wondering: Would this issue be solved by recursive nix?
