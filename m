From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Fix evaluation on ARM.
Date: Sun, 08 Feb 2015 21:49:40 +0000
Message-ID: <6216.c73434100@nixpkgs.nixlore.dev>
In-Reply-To: <6216@nixpkgs.nixlore.dev>
References: <6216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6216#issuecomment-73434100
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem still remains, that is we still have wierd /nix/store/... in documentation. While #6218 is ok for now, i think we need better interface for defaults as just providing default value.
