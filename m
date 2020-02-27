From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 27 Feb 2020 19:53:33 +0000
Message-ID: <80402.c592147167@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-592147167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is the problem I see with
```
  fontsConf = makeFontsConf {
    fontDirectories = [
      twemoji-color-font
    ];
  };
```

this makes an incongruity with the emoji font configured with the system.

But I don't see a better way to fix it :frowning:
