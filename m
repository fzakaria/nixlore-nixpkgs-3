From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Sat, 11 Nov 2017 03:18:03 +0000
Message-ID: <31384.c343636552@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343636552
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#31512 is my local fix for the beta without using valve's runtime.  I'm not sure how it worked with previous runtimes, but now it's expecting `$STEAM_RUNTIME/run.sh` to set the library path.
