From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Tue, 08 Dec 2015 01:18:14 +0000
Message-ID: <10492.c162724307@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-162724307
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that `virtualisation.docker.socketActivation = false;` now solves the issue for some reason.
