From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 08 Dec 2019 18:54:56 +0000
Message-ID: <74758.c562980505@nixpkgs.nixlore.dev>
In-Reply-To: <74758@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#issuecomment-562980505
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was in the original test which sometimes ended up using tentative address. Should be fixed now, PTAL.

cc @tfc @flokli @lheckemann
