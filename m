From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: Strip bonus libraries
Date: Thu, 15 Mar 2018 17:49:22 +0000
Message-ID: <37056.c373465549@nixpkgs.nixlore.dev>
In-Reply-To: <37056@nixpkgs.nixlore.dev>
References: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056#issuecomment-373465549
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that might be easily fixed:

"gettext" does not provide libintl for Linux while it does for macOS. "libiconv" provides libiconv regardless of system though.
