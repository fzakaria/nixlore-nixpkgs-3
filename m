From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxx: 1.1.0 -> 2.0.1
Date: Sat, 13 Apr 2019 17:41:29 +0000
Message-ID: <59188.c482849262@nixpkgs.nixlore.dev>
In-Reply-To: <59188@nixpkgs.nixlore.dev>
References: <59188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59188#issuecomment-482849262
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work so far. Here are a couple of things:

* `hinv` requires `dmidecode`, `pciutils`, and `usbutils`
* The symbols in the iconbox look broken  
![](https://user-images.githubusercontent.com/26470037/56083292-36564300-5e23-11e9-95f4-88f4af0570a9.png) (might be my Virtualbox graphics)
* Most entries in the tools chest menu do not work. For example "System Info", "Desktop Manager", "Search for Files"
