From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Thu, 16 Jul 2020 16:01:08 +0000
Message-ID: <86589.c659508523@nixpkgs.nixlore.dev>
In-Reply-To: <86589@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#issuecomment-659508523
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand where all the unrelated whitespace changes come from.

The 'Perl' section used to consist of a number of sections on different ways of packaging Perl applications.

In this PR, I put those under a 'Packaging Perl programs' section (added a 'Running Perl programs' section before it). Because of that, all the sections on packaging were indented 1 level.
