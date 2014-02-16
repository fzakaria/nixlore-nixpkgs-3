From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The unique option `users.extraUsers.root.hashedPassword' is defined multiple times
Date: Sun, 16 Feb 2014 12:09:51 +0000
Message-ID: <1752.c35195194@nixpkgs.nixlore.dev>
In-Reply-To: <1752@nixpkgs.nixlore.dev>
References: <1752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1752#issuecomment-35195194
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `security.initialRootPassword` to set the root password. I don't know why this is required, but it works.
