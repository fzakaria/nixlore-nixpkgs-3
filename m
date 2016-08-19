From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix Python binding
Date: Fri, 19 Aug 2016 16:07:52 +0000
Message-ID: <17817.c241060760@nixpkgs.nixlore.dev>
In-Reply-To: <17817@nixpkgs.nixlore.dev>
References: <17817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17817#issuecomment-241060760
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done with `fetchpatch`. I also made the patch application conditional on whether Python is enabled for the build, which might cause fewer rebuilds.
