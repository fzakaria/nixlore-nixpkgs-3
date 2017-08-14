From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `optipng`: Segmentation Fault in master
Date: Mon, 14 Aug 2017 20:58:51 +0000
Message-ID: <28106.c322307969@nixpkgs.nixlore.dev>
In-Reply-To: <28106@nixpkgs.nixlore.dev>
References: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106#issuecomment-322307969
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (though I don't know precisely what that may be)

Probably the use of `-Wl,` to pass actual ld flags, e.g. `ld -o foo -lbar -Wl,--gc-sections`.
