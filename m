From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.1.0 -> 1.2.0
Date: Sun, 14 Aug 2016 12:51:36 +0000
Message-ID: <17719.c239672013@nixpkgs.nixlore.dev>
In-Reply-To: <17719@nixpkgs.nixlore.dev>
References: <17719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17719#issuecomment-239672013
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I don't see the unit tests being run without the `doCheck` flag enabled. IIRC it's only enabled by default some places, e.g. `pythonPackages`.

Also I've been maintainer of rofi since the initial commit ;)
