From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] OpenStack (Liberty): Nova, Glance, Neutron, Keystone
Date: Wed, 28 Oct 2015 08:32:06 +0000
Message-ID: <10399.c151764128@nixpkgs.nixlore.dev>
In-Reply-To: <10399@nixpkgs.nixlore.dev>
References: <10399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10399#issuecomment-151764128
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently you can just build each service with `nix-build -A keystone -A glance -A nova -A neutron`, I'll be working this week on modules for each service.
