From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Thu, 11 Apr 2019 08:49:20 +0000
Message-ID: <40706.c482026926@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-482026926
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really unfortunate that this seems to break every now and then, which makes my nixos machine totally unreliable for development. I'd have to create a nix-shell that points to a specific nixpkgs commit and try to update it every now and then (and make sure to test compiling a qt gui project).

Can't we add a test case that compiles a qt gui project so that breakages are detected immediately and automatically? (I'm not too familiar with nixos' automatic tests)
