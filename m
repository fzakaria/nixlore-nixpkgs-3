From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphite-service: simplify options
Date: Sun, 21 Sep 2014 00:07:40 +0000
Message-ID: <3983.c56284326@nixpkgs.nixlore.dev>
In-Reply-To: <3983@nixpkgs.nixlore.dev>
References: <3983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3983#issuecomment-56284326
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use graphite api instead of graphite and influxdb as backend instead of carbon. It's already implemented in module. I don't know if making carbon a default is a best choice, if we make a default, i would rather use influxdb as backend.
