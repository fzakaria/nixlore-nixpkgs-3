From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Fix evaluation on ARM.
Date: Sat, 07 Feb 2015 15:11:40 +0000
Message-ID: <6216.c73368005@nixpkgs.nixlore.dev>
In-Reply-To: <6216@nixpkgs.nixlore.dev>
References: <6216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6216#issuecomment-73368005
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have option for lazy evaluated defaults which would stil have string representation for documentation. Having /nix/store/... listed as default in documentation for derivations also makes no sense. @nbp any idea?
