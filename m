From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show IP in login prompt (?)
Date: Thu, 20 Jun 2019 15:49:28 +0000
Message-ID: <63322.c504079834@nixpkgs.nixlore.dev>
In-Reply-To: <63322@nixpkgs.nixlore.dev>
References: <63322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63322#issuecomment-504079834
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my typical solution to this is to `services.avahi.enable = true;` and then run `avahi-browse -at` on another machine to list all avahi machines on the LAN
