From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux `look` searches for `/usr/share/dict/words` which does not exist
Date: Thu, 31 Aug 2017 18:44:23 +0000
Message-ID: <16545.c326386620@nixpkgs.nixlore.dev>
In-Reply-To: <16545@nixpkgs.nixlore.dev>
References: <16545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16545#issuecomment-326386620
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might take a swing at packaging `words` but this would also require patching `util-linux` to make `look` use the dictionaries from the package. Not sure if I know how that would be done.
