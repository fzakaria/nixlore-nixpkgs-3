From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-code: 1.207 -> 2
Date: Mon, 23 Sep 2019 02:42:12 +0000
Message-ID: <68396.c533944867@nixpkgs.nixlore.dev>
In-Reply-To: <68396@nixpkgs.nixlore.dev>
References: <68396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68396#issuecomment-533944867
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like adding the TTF fonts confused Emacs / Spacemacs and it grabs the ttf fonts by default.

I haven't been able to pinpoint how to make Emacs play nice with this update, however if someone is having the same issue please just disambiguate the font to be used:

![EmacsWithOTF](https://user-images.githubusercontent.com/303897/65399344-bcd36100-dd81-11e9-9b5b-ab94ea7ffa3f.png)

![EmacsWithTTF](https://user-images.githubusercontent.com/303897/65399351-c5c43280-dd81-11e9-8601-f962f172b0b9.png)
