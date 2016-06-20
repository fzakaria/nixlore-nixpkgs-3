From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python `magic` module broken on Darwin
Date: Mon, 20 Jun 2016 16:53:50 +0000
Message-ID: <16361.c227201455@nixpkgs.nixlore.dev>
In-Reply-To: <16361@nixpkgs.nixlore.dev>
References: <16361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16361#issuecomment-227201455
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think on Darwin it should be libmagic.dylib. Can you verify that /nix/store/zya4z254w26sss2wdajbagjb6aw7g364-file-5.25/lib/ has something in it?
