From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Sat, 05 Nov 2016 20:18:26 +0000
Message-ID: <19815.c258637988@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-258637988
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst the super argument is the left-hand-side of the update operator, so if it does not have a name yet, you can probably name it before using the update operator on it.
