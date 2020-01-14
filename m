From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: build some unfree packages locally
Date: Tue, 14 Jan 2020 18:02:28 +0000
Message-ID: <68627.c574299385@nixpkgs.nixlore.dev>
In-Reply-To: <68627@nixpkgs.nixlore.dev>
References: <68627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68627#issuecomment-574299385
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth doesn't it still try to substitute the source archives from the local private cache, and then the build phase should take not much more time than unpacking a NAR? If yes, I think this is better made explicit.
