From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sun, 04 Aug 2019 20:26:49 +0000
Message-ID: <65802.c518033593@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518033593
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, they do not really _use_ 16G (not even 8G when `--cores 16`), that seems clear from my previous measurements, but I assume they run into some [overcommit](https://en.wikipedia.org/wiki/Memory_overcommitment) limit &ndash; a theory that got supported by my experiment (but I don't really know).
