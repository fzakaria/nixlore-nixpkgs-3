From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SHA hash incorrect for ghcjs-boot
Date: Wed, 04 Feb 2015 18:15:09 +0000
Message-ID: <6143.c72907512@nixpkgs.nixlore.dev>
In-Reply-To: <6143@nixpkgs.nixlore.dev>
References: <6143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6143#issuecomment-72907512
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, on `case-insensitive` of all places. Good catch, though!

As `case-insensitive` itself is a submodule of ghcjs-boot it could be nothing more than getting ghcjs-boot to pull a version past that fix.
