From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New OpenSSL vulnerabilities
Date: Fri, 08 Aug 2014 18:41:35 +0000
Message-ID: <3485.c51641710@nixpkgs.nixlore.dev>
In-Reply-To: <3485@nixpkgs.nixlore.dev>
References: <3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3485#issuecomment-51641710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master was recently merged into staging, so I don't think there should be any significant increase in the number of re-builds. Only the builds being finished will be available on master as well.

The only recent thing in staging is that openssl bump. I watched status of the previous staging rebuild, and there were ~150 build regressions against master, most of them looked just transient (completely finished but time-outed).
