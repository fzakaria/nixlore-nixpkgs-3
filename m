From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchpatch: quote excludes
Date: Sun, 15 Jul 2018 11:04:57 +0000
Message-ID: <43538.c405083585@nixpkgs.nixlore.dev>
In-Reply-To: <43538@nixpkgs.nixlore.dev>
References: <43538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43538#issuecomment-405083585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we might additionally block empty result of `fetchpatch` somehow, either make the derivation fail or recognize the hash at evaluation time.
