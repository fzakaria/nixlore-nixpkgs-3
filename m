From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: build static and dynamic libs separately
Date: Tue, 11 Feb 2020 16:40:00 +0000
Message-ID: <79810.c584727864@nixpkgs.nixlore.dev>
In-Reply-To: <79810@nixpkgs.nixlore.dev>
References: <79810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79810#issuecomment-584727864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the divison could make more sense in future when `pkgsStatic` might be adding `-flto`, though perhaps that would be sufficiently useful even for building dynamic libs.
