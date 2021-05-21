From: "ttytm" <ttytm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Plasma 5] Reverse/natural scrolling doesn't stick
Date: Fri, 21 May 2021 20:48:53 +0000
Message-ID: <51875.c846251880@nixpkgs.nixlore.dev>
In-Reply-To: <51875@nixpkgs.nixlore.dev>
References: <51875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51875#issuecomment-846251880
X-GitHub-Login: ttytm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have still this issue on kde

`Option "NaturalScrolling" "on"`

solved it for me.

had to add this option to the configuration file. It was the `30-touchpad.conf` file in
`/etc/X11/xorg.conf.d/`
