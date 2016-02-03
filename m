From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Wed, 03 Feb 2016 00:59:37 +0000
Message-ID: <12770.c178929653@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-178929653
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Maybe I do not understand correctly. Does build-maven handle dependency JARs?
Effectively, this builds using maven and places the resulting JAR in the nix-store, correct? Maybe I am missing something.
I did not know about writeText, I will definitely be stealing that :)
