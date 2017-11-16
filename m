From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Thu, 16 Nov 2017 20:19:18 +0000
Message-ID: <31075.c345050173@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-345050173
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 I wasn't actually sure what happens on your system -- for some reason `libc.so.6` gets opened but for now I don't see why this happens. Do you have any entries in `LD_LIBRARY_PATH`? Do I get it correctly that `/run/opengl-driver` points to `mesa_drivers` from nixpkgs now?
