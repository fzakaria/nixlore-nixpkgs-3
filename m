From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: enable official branding
Date: Sat, 14 Apr 2018 16:51:59 +0000
Message-ID: <36449.c381343041@nixpkgs.nixlore.dev>
In-Reply-To: <36449@nixpkgs.nixlore.dev>
References: <36449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36449#issuecomment-381343041
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK! I'll open a separate pull request that removes `--disable-pulseaudio`, `--disable-tests`, `--disable-necko-wifi`, and `--disable-alsa`, test that, and ask you to re-evaluate when it gets merged.

On `--with-system-nss`: it would be preferable to leave it as is because we apply some patches on top of NSS. Generally, NixOS uses system libraries and not ones that are bundled with the package.
