From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Thu, 23 May 2019 16:38:31 +0000
Message-ID: <61719.c495293963@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-495293963
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regards to your cursor issue I have added the `unclutter-xfixes` package to my dedicated htpc setups and then execute it on login. This hides the cursor when the mouse isn't being moved.

As far as blank display you might consider trying something like [this](https://unix.stackexchange.com/a/38179).
