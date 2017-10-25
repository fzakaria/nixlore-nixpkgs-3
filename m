From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-node-exporter: 0.14.0 -> 0.15.0
Date: Wed, 25 Oct 2017 15:51:05 +0000
Message-ID: <30535.c339377262@nixpkgs.nixlore.dev>
In-Reply-To: <30535@nixpkgs.nixlore.dev>
References: <30535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30535#issuecomment-339377262
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using DynamicUser breaks the systemd and logind collectors. I've reverted this change to use the nobody user again for now: 63bbada520fff237adf97dd5c846371df4e06c64
