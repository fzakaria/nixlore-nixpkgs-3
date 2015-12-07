From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Mon, 07 Dec 2015 22:57:10 +0000
Message-ID: <10492.c162698161@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-162698161
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started experiencing this after this commit: https://github.com/NixOS/nixpkgs/commit/a6c42b59459ad08a76fa13fc4019f93ae8d75335

It started working again after setting virtualisation.docker.socketActivation = false;
