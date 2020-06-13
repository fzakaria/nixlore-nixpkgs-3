From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Sat, 13 Jun 2020 10:54:52 +0000
Message-ID: <65231.c643606694@nixpkgs.nixlore.dev>
In-Reply-To: <65231@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#issuecomment-643606694
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I managed to get the output of grub to the serial console, which is easier to deal with.
I added a test to check if the password protection and booting works.
