From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Thu, 03 Oct 2019 08:20:26 +0000
Message-ID: <53033.c537841132@nixpkgs.nixlore.dev>
In-Reply-To: <53033@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#issuecomment-537841132
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use neither networkd or ovs (just need it when running mininet but I don't actually test the SDN capabilities). I can see some breaking changes. Considering the few people using the module that may be fine.
@netixx would you  mind adding yourself as the maintainer of the module. You changes complexify it so we need someone to potentially deal wit the aftermath :p
