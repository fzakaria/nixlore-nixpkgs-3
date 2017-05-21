From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:29:56 +0000
Message-ID: <25976.c302957560@nixpkgs.nixlore.dev>
In-Reply-To: <25976@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#issuecomment-302957560
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's worth to avoid the mass replace for now, assigning the `hostPlatform` meaning to `stdenv`.  I haven't thought about it much recently; it's mostly a general avoidance of large code changes, as they tend to be costly later for various reasons, e.g. cherry-picking.
