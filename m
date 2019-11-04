From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase fails to start
Date: Mon, 04 Nov 2019 13:32:36 +0000
Message-ID: <72324.c549354378@nixpkgs.nixlore.dev>
In-Reply-To: <72324@nixpkgs.nixlore.dev>
References: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324#issuecomment-549354378
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about uid? Is it by chance < 1000 ?

> The special value "@system" can be used to check if the user id is within the system user range.
