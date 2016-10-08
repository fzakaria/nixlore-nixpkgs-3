From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Sat, 08 Oct 2016 19:33:10 +0000
Message-ID: <18558.c252443777@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252443777
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the Haskell eXchange somebody mentioned that this error could be due to the [hardening changes](https://github.com/NixOS/nixpkgs/pull/12895). 

How can I disable these features for the C/C++ compiler that GHC is using?
