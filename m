From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Tue, 09 Jun 2020 08:18:47 +0000
Message-ID: <88946.r426896106@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#pullrequestreview-426896106
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Approach to merging seems better done separately.

Looking at this, it would appear OK as an immediate fix, but most builds are not fixed yet:
- [x] 5.7 (merged from master a bit later)
- [x] 5.6
- 5.4 remains OK
- [x] 4.19
- [x] 4.14
- [x] 4.4
