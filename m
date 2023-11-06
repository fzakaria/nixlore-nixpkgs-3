From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Mon, 06 Nov 2023 13:36:55 +0000
Message-ID: <27199.c1794844276@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-1794844276
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all that should be needed is `virtualisation.spiceUSBRedirection.enable = true;`. I've beein using it for a few NixOS releases.
