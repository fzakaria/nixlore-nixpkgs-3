From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Fri, 09 Jun 2023 09:40:50 +0000
Message-ID: <87909.c1584283720@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1584283720
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build some stuff on this branch, here is what I got in failures so far:
```
clisp.log
ctx.log
ekho.log
elf-dissector-unstable.log
etesync-dav.log
grub4dos.log
infamousPlugins.log
keybinder.log
koboredux.log
libftdi.log
netris.log
nokogiri.log
poppler-qt5.log
python310Packages.mlflow-server.log
python310Packages.rfc3986-validator.log
redshift.log
runit.log
shocco.log
shogun.log
tremor.log
tudu.log
yash.log
```
I planned to start opening PRs over the weekend.
I can share logs is you want them.
