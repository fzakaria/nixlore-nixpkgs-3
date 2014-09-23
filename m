From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Tue, 23 Sep 2014 04:50:36 +0000
Message-ID: <2100.c56476104@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-56476104
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to mount the USB somewhere before unetbootin can see it. Make sure you're running it as root. I can only say that unetbootin does work with NixOS ISOs.
