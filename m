From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox 'cannot coerce an integer to a string'
Date: Tue, 07 Feb 2017 06:29:49 +0000
Message-ID: <22487.c277913229@nixpkgs.nixlore.dev>
In-Reply-To: <22487@nixpkgs.nixlore.dev>
References: <22487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22487#issuecomment-277913229
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround/solution: Changing the line of `extpackRev` to string will make it work. Just not sure whether it is intended, or is it a bug of Nix, so I am not pushing a pull request for now.
