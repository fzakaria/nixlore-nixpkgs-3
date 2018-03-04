From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sun, 04 Mar 2018 01:26:48 +0000
Message-ID: <36266.c370194118@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370194118
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs tries to have the minimal set of versions that generally covers the needs of building dependent software. 

It seems to me the sole reason for this philosophy is to save on compute costs - so that the main build farm doesn't have to build every version of every package known to man.  However, why should we care? People can build old versions themselves. Aren't we significantly hurting ourselves with the restriction?
