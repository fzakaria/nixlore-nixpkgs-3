From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam module: enable pam_keyinit.so by default
Date: Wed, 31 Jan 2018 00:28:57 +0000
Message-ID: <30333.c361782012@nixpkgs.nixlore.dev>
In-Reply-To: <30333@nixpkgs.nixlore.dev>
References: <30333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30333#issuecomment-361782012
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely recall trying to extend the test to cover the failing usecases but it went nowhere (and now don't recall much of the subtleties). Mostly I think it had to do with mounting encrypted directories at other times than login.
