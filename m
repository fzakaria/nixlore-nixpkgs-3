From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add network-online.target as wanted by geoclue2
Date: Sat, 02 May 2020 03:54:42 +0000
Message-ID: <86437.c622664074@nixpkgs.nixlore.dev>
In-Reply-To: <86437@nixpkgs.nixlore.dev>
References: <86437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86437#issuecomment-622664074
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If geoclue fails on startup without a network, that's a bug in geoclue. I'm not saying we shouldn't work around that, but ideally we want this fixed upstream.
