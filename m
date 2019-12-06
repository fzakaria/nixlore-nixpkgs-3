From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit prompt shows multiple users
Date: Fri, 06 Dec 2019 03:21:13 +0000
Message-ID: <75075.c562415945@nixpkgs.nixlore.dev>
In-Reply-To: <75075@nixpkgs.nixlore.dev>
References: <75075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75075#issuecomment-562415945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to have been this way for a long time
* https://github.com/NixOS/nixpkgs/commit/7980c71d9c56cc0b922f8bf27c24141657c4b9ca

My recommendation is we just use the default way it is in polkit.
As far as I can tell,  `given that adding users to the wheel is the default way of "making them admins"` is how it's done in NixOS.
