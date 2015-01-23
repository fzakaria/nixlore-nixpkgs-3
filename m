From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Fri, 23 Jan 2015 10:15:05 +0000
Message-ID: <2281.c71173154@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71173154
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to start with stdenv and I stuck with perl. There the configure phase collects many things, and I still haven't caught all (some needed me to use two different build machines and kernels to detect them). My WIP on determinism is on https://github.com/vcunat/nixpkgs/commits/v/determ, re-based on some staging version.
