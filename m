From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Fri, 01 Jan 2016 07:52:46 +0000
Message-ID: <11915.c168291027@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-168291027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do I need to do to allow for network access during the buildPhase?

We strongly avoid allowing that except for fixed-output derivations (where hash of the result is given in advance; e.g. `fetch*` calls).
