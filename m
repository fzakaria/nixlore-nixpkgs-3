From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypaint fails on start
Date: Thu, 23 Apr 2020 13:42:10 +0000
Message-ID: <85860.c618401321@nixpkgs.nixlore.dev>
In-Reply-To: <85860@nixpkgs.nixlore.dev>
References: <85860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85860#issuecomment-618401321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running Wayland? This looks like https://github.com/mypaint/mypaint/issues/791 and it is supposed to be fixed in 2.0.0.

2.0 did not make it into 20.03, though, so you might want to apply `https://github.com/mypaint/mypaint/commit/1e2867e0e5eed650fc76aca9bdd57d95a5100080.patch` and report back if it fixes the issue. We might backport the patch if it is the case.
