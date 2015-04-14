From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 09:11:03 +0000
Message-ID: <7354.c92709726@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-92709726
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp here is a minimal config that reproduce the sshd error. no custom modules included. I can reproduce this on multiple real hosts.

http://nixpaste.noip.me/raw/rxWrMt9u
