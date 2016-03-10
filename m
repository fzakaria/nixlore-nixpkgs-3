From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: expected function body after function declarator AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER in IOHIDDevice.h
Date: Thu, 10 Mar 2016 04:21:08 +0000
Message-ID: <13779.c194656726@nixpkgs.nixlore.dev>
In-Reply-To: <13779@nixpkgs.nixlore.dev>
References: <13779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13779#issuecomment-194656726
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main reason is that it wasn't trivial when I tried bumping the versions, so I made them inconsistent instead. I'd love for someone to take care of bumping the remaining ones and ironing out issues that arise. It can be a bit of a delicate dance though, given the relationship with the bootstrap tools.
