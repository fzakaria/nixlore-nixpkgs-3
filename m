From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 14:22:27 +0000
Message-ID: <12653.c176205071@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176205071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: example directly in this PR: https://github.com/NixOS/nixpkgs/pull/12653/files#diff-dcba170e079cd72958889058d01a4a02R128 I want to choose some defaults for `systemPackages` but only if the code didn't specify the output explicitly.
