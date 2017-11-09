From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot change UI language in firefox and thunderbird
Date: Thu, 09 Nov 2017 05:16:21 +0000
Message-ID: <30962.c343049801@nixpkgs.nixlore.dev>
In-Reply-To: <30962@nixpkgs.nixlore.dev>
References: <30962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30962#issuecomment-343049801
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a complete answer, but a couple of notes about Firefox:

* I think you need to install the language pack and dictionary from [this page](https://addons.mozilla.org/en-US/firefox/language-tools/). In my case Canadian English wasn't listed, so I searched for and found [this unofficial one](https://addons.mozilla.org/en-US/firefox/addon/canadian-english-dictionary/?src=api).

* Once you have it installed, you may need to select it. For spelling, I right-clicked a text field, made sure "check spelling" was checked, and under "Languages" found that "English (Canada)" was already selected. For the UI language, there's some discussion [here](https://nixos.org/nix-dev/2013-January/010348.html) but I haven't tried it because I couldn't find a Canadian English UI pack.
