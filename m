From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU segfault when a test VM is interactively started
Date: Sat, 12 Oct 2019 18:51:26 +0000
Message-ID: <69158.c541351965@nixpkgs.nixlore.dev>
In-Reply-To: <69158@nixpkgs.nixlore.dev>
References: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158#issuecomment-541351965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I guess it needs a wrapper. Pretty sure you don't run into https://github.com/NixOS/nixpkgs/issues/54278 ever if the executable is wrapped.
