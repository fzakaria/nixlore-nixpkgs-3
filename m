From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Sun, 02 Jun 2019 00:36:40 +0000
Message-ID: <62421.c497988383@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-497988383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could try to build some of these dependencies lighter but since almost everything comes from `systemd` closure, user will have it already installed.
