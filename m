From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should cabal.mkDerivation reset modification times?
Date: Sat, 05 Apr 2014 16:21:50 +0000
Message-ID: <1280.c39642917@nixpkgs.nixlore.dev>
In-Reply-To: <1280@nixpkgs.nixlore.dev>
References: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280#issuecomment-39642917
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, then broken release tarballs go undetected. I consider it a feature that these builds fail, not a bug.
