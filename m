From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Fri, 28 Dec 2018 15:09:16 +0000
Message-ID: <52863.c450373818@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-450373818
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (b861ebb4c634cd474a1c688b61ab16c9c7eb7257) [broke](https://hydra.nixos.org/build/86449641) the `nixos.tests.nat.firewall-conntrack` test.
