From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontforge: CVE-2020-5395, CVE-2020-5496
Date: Sat, 30 May 2020 18:38:36 +0000
Message-ID: <88557.c636368642@nixpkgs.nixlore.dev>
In-Reply-To: <88557@nixpkgs.nixlore.dev>
References: <88557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88557#issuecomment-636368642
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/01d4cg8iwh6y0gb7zc0vz84q3spc927y-CVE-2020-5395+CVE-2020-5496.patch.drv` definetely builds locally for me. @grahamc do you have an idea?

@Fridh note that the check `fontforge on {x86_64-linux,aarch64-linux}` resulted in a success.
