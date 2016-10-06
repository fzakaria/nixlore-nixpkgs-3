From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Thu, 06 Oct 2016 16:00:25 +0000
Message-ID: <19081.c252007788@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-252007788
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unrelated, accessibility bus is not strictly required. 
I'm aware and have already looked into it, adding a correct `--with-dbus-services=` to the build file and adding the at-spi2-core package to systemd.packages should fix it.
The patch somehow got lost in my rebases...
