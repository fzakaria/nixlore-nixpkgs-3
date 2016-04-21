From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-push fails on Darwin when build-use-chroot = true
Date: Thu, 21 Apr 2016 17:53:25 +0000
Message-ID: <10853.c213037595@nixpkgs.nixlore.dev>
In-Reply-To: <10853@nixpkgs.nixlore.dev>
References: <10853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10853#issuecomment-213037595
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used Darwin sandboxes for months, so I'm not even sure this is still an issue. What is an issue, however, is that non-sandboxed Darwin stdenv won't build from master (and hasn't since around April 1?). Is this a known problem? Is anybody maintaining the Darwin port?
