From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Fri, 28 Jan 2022 23:09:50 +0000
Message-ID: <76108.c1024731504@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-1024731504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to pass USB devices from the host to the guests, the user needs to be in the vboxusers group.

In my case, I had nothing in environment.systemPackages, but adding myself to the group vboxusers fixed it.
