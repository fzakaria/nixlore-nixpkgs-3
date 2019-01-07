From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Mon, 07 Jan 2019 04:51:39 +0000
Message-ID: <53532.c451821447@nixpkgs.nixlore.dev>
In-Reply-To: <53532@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#issuecomment-451821447
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Oh right, read the OP. Yeah, that is pretty annoying issue – meson simply does not allow that. I would suggest creating a `meson.build` file in the `dbus` dir, or maybe just change the output to `@BASENAME@` – it should not matter where it is generated, since we only need it for installation.


Thanks, I'll try that :+1:
