From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Add support for setting test flags
Date: Thu, 09 Jan 2020 11:57:14 +0000
Message-ID: <75061.c572529902@nixpkgs.nixlore.dev>
In-Reply-To: <75061@nixpkgs.nixlore.dev>
References: <75061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75061#issuecomment-572529902
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I largely gave up on `buildRustPackage` myself. I think this looks better now. What we should add is documentation to `doc/languages-frameworks/rust.section.md` and preferable some kind of test for this seldomly used feature. We do not want it to bitrot :)
