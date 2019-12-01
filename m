From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 17:36:22 +0000
Message-ID: <74761.c560135133@nixpkgs.nixlore.dev>
In-Reply-To: <74761@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#issuecomment-560135133
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc oh, I had no idea `succeed` accepts varargs. I've changed some of the calls, left multiple calls in others (e.g. your example) because the formatter wants me to have both commands on single line which I think is worse for readability.
