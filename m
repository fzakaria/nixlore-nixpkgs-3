From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive is outdated
Date: Tue, 04 Jul 2017 06:36:38 +0000
Message-ID: <27086.c312792824@nixpkgs.nixlore.dev>
In-Reply-To: <27086@nixpkgs.nixlore.dev>
References: <27086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27086#issuecomment-312792824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be easiest to simply run `curl https://github.com/NixOS/nixpkgs/commit/7aa140488aa.patch | git am` in such cases...
