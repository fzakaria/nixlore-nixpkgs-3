From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: take libusb include path from pkg-config
Date: Sun, 23 Oct 2016 06:11:55 +0000
Message-ID: <19734.c255571750@nixpkgs.nixlore.dev>
In-Reply-To: <19734@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734#issuecomment-255571750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KaiHa I don't see how it is being used here. I checked all executable and none is linked against libusb. Or does gpg use `dlopen` at runtime?
