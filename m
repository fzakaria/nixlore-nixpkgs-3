From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenHAB: packages and module
Date: Mon, 20 Feb 2023 14:58:31 +0000
Message-ID: <55364.c1437151200@nixpkgs.nixlore.dev>
In-Reply-To: <55364@nixpkgs.nixlore.dev>
References: <55364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55364#issuecomment-1437151200
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue that I’m seeing with openhab’s progress is that every attempt to add this is trying really hard to do everything, while just having the package definitions in nixpkgs would be a really good start. Adding a good nixos module on top of that would a cherry on cake, but its also perfectly reasonable for it to be configured with plain `environment."etc"...` and `systemd.service` declarations at first (so people can experiment and find what works well.)
