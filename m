From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 00:51:36 +0000
Message-ID: <66499.c520275810@nixpkgs.nixlore.dev>
In-Reply-To: <66499@nixpkgs.nixlore.dev>
References: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520275810
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some magic somewhere that makes that `fetchpatch -> fetchurl -> curl` discards `curl.override` in overlays but retains `curl.overrideAttrs`?
