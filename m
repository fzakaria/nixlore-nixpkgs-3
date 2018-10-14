From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 19:19:48 +0000
Message-ID: <45030.c429654106@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-429654106
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil other then `hardware.opengl.driSupport32Bit = true;` in your `configuration.nix`, there is nothing special required for 32bit libs. I am running nixpkgs master with this pr merged and steam it is working fine. I didn't test with `linuxPackages_latest` though. Can you check if the `/run/opengl-driver-32/lib` points to the lib32 output?
