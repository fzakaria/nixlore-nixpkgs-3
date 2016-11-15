From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: 1.7 -> 1.8
Date: Tue, 15 Nov 2016 10:43:34 +0000
Message-ID: <20424.c260608441@nixpkgs.nixlore.dev>
In-Reply-To: <20424@nixpkgs.nixlore.dev>
References: <20424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20424#issuecomment-260608441
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2013-6889 (in the current installation, the binary to not seem to have the setuid root flag so it seems nixos is not vulnerable to this)

Full release announcement available here: http://lists.gnu.org/archive/html/info-gnu/2016-10/msg00002.html
