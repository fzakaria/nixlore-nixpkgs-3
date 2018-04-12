From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:37:01 +0000
Message-ID: <38860.c380868339@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860#issuecomment-380868339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And of course modprobe also has analogs on other platforms.

But what is the point of having `unixtools` at all? I thought the idea was precisely to make the scripts that fail on other `unix` platforms break on `linux` in the same way,
