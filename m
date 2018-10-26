From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Fri, 26 Oct 2018 11:58:37 +0000
Message-ID: <49074.c433383943@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-433383943
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically feasible but I can't see a use case where this would be useful (a boolean switch that would just make the build fail).
Keeping in mind that it was already failing up to now, so anyone trying to do it out of tree would see the build failure.

Thank you for the review and the approval nonetheless! @ryantm
