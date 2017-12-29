From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cc-wrapper: Fix bug if dynamicLinker not found
Date: Fri, 29 Dec 2017 14:48:27 +0000
Message-ID: <31209.c354455036@nixpkgs.nixlore.dev>
In-Reply-To: <31209@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209#issuecomment-354455036
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson I've resolved the mingw-w64 problems in #33167 -- cross-compilation to win64 target seems to work with this.
