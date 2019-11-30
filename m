From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rpy2: 2.9.5 -> 3.2.2
Date: Sat, 30 Nov 2019 10:24:58 +0000
Message-ID: <74537.c559942913@nixpkgs.nixlore.dev>
In-Reply-To: <74537@nixpkgs.nixlore.dev>
References: <74537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74537#issuecomment-559942913
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I cannot reproduce that. Neither on this branch, nor on master. This PR really shouldn't change anything for sage, since sage uses the py2 version which is still pinned on the same version.

The full log would be interesting. Is the failure reproducible for you?
