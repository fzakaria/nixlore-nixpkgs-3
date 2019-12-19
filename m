From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Thu, 19 Dec 2019 13:02:51 +0000
Message-ID: <75878.c567480623@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-567480623
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that reverting ebtables to 2.0.10-4 fixes this.

Not sure what the next step is.
