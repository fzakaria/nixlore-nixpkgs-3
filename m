From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Mon, 14 Dec 2015 13:51:49 +0000
Message-ID: <10828.c164443183@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-164443183
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra using openstack nixos tests (mysql, quite IO intensive):
- using `cache=writeback` I observed the startup time to be around 800s
- using `cache=none` I observed the startup time to be around 350s
