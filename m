From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Wed, 27 Apr 2016 12:17:02 +0000
Message-ID: <15008.c215064491@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008#issuecomment-215064491
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source package version 45.0.2 with GTK+3 enabled (`pkgs.wrapFirefox (pkgs.firefox-unwrapped.override { enableGTK3 = true; }) {}`) renders widgets correctly.
