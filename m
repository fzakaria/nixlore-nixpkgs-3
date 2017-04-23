From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20170409 -> 0.0.20170421
Date: Sun, 23 Apr 2017 10:21:37 +0000
Message-ID: <25127.c296433346@nixpkgs.nixlore.dev>
In-Reply-To: <25127@nixpkgs.nixlore.dev>
References: <25127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25127#issuecomment-296433346
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because cpp warnings are promoted to errors. Maybe add `-Wno-error=cpp` or something.
