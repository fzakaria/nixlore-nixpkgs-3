From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Preview: add NixOS modules for OpenStack Nova, Keystone, Neutron, Glance
Date: Fri, 27 Nov 2015 09:44:10 +0000
Message-ID: <10839.c160097318@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839#issuecomment-160097318
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a test that boots up the whole cluster and configures it, boots NixOS guest and verifies it's running. I can't connect to it yet as networking isn't configured correctly.
