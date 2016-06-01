From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 01 Jun 2016 19:54:35 +0000
Message-ID: <15862.c223105735@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-223105735
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yah I did mean that the "defaults" would be more like a starter pack option that enabled a bunch of recommended nginx settings. Maybe options that are off by default but you can enable like `services.nginx.reccomendedSecurityOptions = true;` and `services.nginx.recommendedPerformanceOptions = true;`. Or maybe a separate module like `services.nginx-reccomendations.enable = true;` with sub-options like `services.nginx-reccomendations.performance = false;`
