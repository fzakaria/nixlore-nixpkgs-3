From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: 3.20.1 -> 4.4.29
Date: Mon, 13 Jun 2016 19:01:46 +0000
Message-ID: <16195.c225676244@nixpkgs.nixlore.dev>
In-Reply-To: <16195@nixpkgs.nixlore.dev>
References: <16195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16195#issuecomment-225676244
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before backporting this to stable, consider whether to also backport the recent shift towards bundled libraries

Yes, I think we should backport that change, too: it will make maintenance easier and it makes Dropbox more reliable for me. (It starts correctly 90% of the time, rather than 15% of the time.)
