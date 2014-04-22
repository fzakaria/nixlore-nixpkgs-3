From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: update from 1.4.21 to 1.4.22, service from Upstart to systemd
Date: Tue, 22 Apr 2014 14:16:04 +0000
Message-ID: <2335.c41044492@nixpkgs.nixlore.dev>
In-Reply-To: <2335@nixpkgs.nixlore.dev>
References: <2335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2335#issuecomment-41044492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now I have to start unbound manually and there is a bug in the default configuration that binds the deamon to 127.0.0.0, not 127.0.0.1
