From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Tue, 18 Aug 2015 11:32:04 +0000
Message-ID: <9307.c132181623@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-132181623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx: there's a detailed description of version ordering http://nixos.org/nix/manual/#ssec-version-comparisons. There's the special function of "pre" substring in there as the smallest element. But peti's solution should work the same in this case.
