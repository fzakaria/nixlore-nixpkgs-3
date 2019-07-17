From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: 1.1.4 -> 1.2.0
Date: Wed, 17 Jul 2019 10:28:41 +0000
Message-ID: <64730.c512197621@nixpkgs.nixlore.dev>
In-Reply-To: <64730@nixpkgs.nixlore.dev>
References: <64730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64730#issuecomment-512197621
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the tray apps do indeed work. The only things left are `syncthing-gtk` and the init NixOS test. Both of which are failing due to something other than this PR, but might as well fix them :)
