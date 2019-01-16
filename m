From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Wed, 16 Jan 2019 17:20:03 +0000
Message-ID: <53139.c454863877@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-454863877
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After I've added config file to both directories
```
    install -Dm644 ${./75-twemoji.conf} $out/etc/fonts/conf.d/75-twemoji.conf
    install -Dm644 ${./75-twemoji.conf} $out/etc/fonts/2.11/conf.d/75-twemoji.conf
```
the font is correctly displayed everywhere with penultimate disabled. 

~~UPD: After spending some time trying to get it work with penultimate enabled, it finally worked with `99-twemoji.conf` 🎉~~ (I forgot to switch a configuration 🙁. still doesn't work with penultimate (wrong size, some glyphs are not displayed) )
