From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeoffice: unable to unlock
Date: Wed, 16 Oct 2019 16:34:15 +0000
Message-ID: <71228.c542786914@nixpkgs.nixlore.dev>
In-Reply-To: <71228@nixpkgs.nixlore.dev>
References: <71228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71228#issuecomment-542786914
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed `/bin/ls`. If I make a `/bin/ls` symlink, registration works. I get an error again when I remove the symlink.
