From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux `look` searches for `/usr/share/dict/words` which does not exist
Date: Mon, 23 Sep 2019 01:08:58 +0000
Message-ID: <16545.c533935945@nixpkgs.nixlore.dev>
In-Reply-To: <16545@nixpkgs.nixlore.dev>
References: <16545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16545#issuecomment-533935945
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ```nixpkgs.scowl``` provides this list for us. But, I don't think we want to put it in everyone's closure. Instead, I think we can make a NixOS module using the ```WORDLIST``` env var
