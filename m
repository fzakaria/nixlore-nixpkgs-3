From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathcomp 1.6.1 and related fixes
Date: Sun, 29 Jan 2017 18:25:30 +0000
Message-ID: <22223.c275934520@nixpkgs.nixlore.dev>
In-Reply-To: <22223@nixpkgs.nixlore.dev>
References: <22223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22223#issuecomment-275934520
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS and I can confirm that I can now run successfully the command:

    From mathcomp Require algebra.ssrnum.

which was failing with Coq 8.6 and Math-Comp 1.6.1 before this change.
