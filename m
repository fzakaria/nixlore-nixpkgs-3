From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The unique option `users.extraUsers.root.hashedPassword' is defined multiple times
Date: Sun, 16 Feb 2014 12:34:57 +0000
Message-ID: <1752.c35195645@nixpkgs.nixlore.dev>
In-Reply-To: <1752@nixpkgs.nixlore.dev>
References: <1752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1752#issuecomment-35195645
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if you want to use `passwordFile` instead of `hashedPassword`, you need to explicitly set `hashedPassword` to `null`
