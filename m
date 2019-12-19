From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Thu, 19 Dec 2019 06:57:12 +0000
Message-ID: <75878.c567361836@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-567361836
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue. I have the nixos firewall enabled, and it complains it can't find ebtables. If I install it separately that error goes away but I still see the errors posted by @izuk above
