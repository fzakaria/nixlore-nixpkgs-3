From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Tue, 25 Feb 2014 19:00:14 +0000
Message-ID: <1187.c36044302@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-36044302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Mesa: I will send @wizeman the change I meant, probably this week. Nothing will need to rebuild, except for mesa itself (but not the instance that all packages depend on for building).
- @edolstra's suggestion: I believe it's best to simply add `paxctl` package unconditionally to stdenv (it's just a few kilobytes).
