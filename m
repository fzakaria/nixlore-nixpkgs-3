From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport: Disable firefox vlc 1803
Date: Sun, 12 Aug 2018 10:42:32 +0000
Message-ID: <44931.c412334089@nixpkgs.nixlore.dev>
In-Reply-To: <44931@nixpkgs.nixlore.dev>
References: <44931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44931#issuecomment-412334089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Correct](https://support.mozilla.org/en-US/kb/npapi-plugins) (Flash has an exception).  It stopped in 52, and that's the oldest ESR we have.  There might be more such cases in the wrapper, even on master.
