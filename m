From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Wed, 02 Mar 2016 20:56:41 +0000
Message-ID: <13452.c191426672@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-191426672
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the LibreOffice store path you have?

```
[skrzyp@ono-sendai:~]$ ls /nix/store/ | grep libreoffice
b2xgca7yf5nq8j2jw6nl1hklvkwxjs3w-libreoffice-help-5.1.0.3.tar.xz.lock
gagg2wcmqb9ba5qr4qqsaax8ir5bpy11-libreoffice-5.1.0.3.tar.xz.drv
lc47l09i2rbpp2m7n2h80jbpc43yr5w9-libreoffice-help-5.1.0.3.tar.xz.drv
lqnlij473yizqlz13yl2rl5iljf81nik-libreoffice-translations-5.1.0.3.tar.xz.drv
pkxvhf0frawh0y8kygkc827xrcxxprgy-glm-0.9.4.6-libreoffice.zip.lock
r0d6gzvxn07nkf3n3vdy72q2z4aw2gf1-glm-0.9.4.6-libreoffice.zip.drv
vnj9iydg2pgzgl575ky21r89cf2szrks-libreoffice-translations-5.1.0.3.tar.xz.lock
x5hyzyp8a3jpfdjh7agh2klg4svdiqkg-libreoffice-5.1.0.3.drv
ylmshk43jsdfi6dwfybj9a5yjhq5px2y-libreoffice-5.1.0.3.tar.xz.lock
zhvj8rhmknys2hhxgwl18y1bygm7qjgd-libreoffice-5.1.0.3
```
