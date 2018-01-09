From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc, binutils: Narrow down ARM hack so only native builds are affected
Date: Tue, 09 Jan 2018 22:42:28 +0000
Message-ID: <33676.c356438449@nixpkgs.nixlore.dev>
In-Reply-To: <33676@nixpkgs.nixlore.dev>
References: <33676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33676#issuecomment-356438449
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 ugh, I'm really sorry! I did not expect my earlier revert to affect anything other than `armv7l-linux` native builds.
