From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with sh: jupyter: command not found
Date: Sun, 01 Sep 2019 15:35:45 +0000
Message-ID: <42904.c526928931@nixpkgs.nixlore.dev>
In-Reply-To: <42904@nixpkgs.nixlore.dev>
References: <42904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42904#issuecomment-526928931
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding pythonPackages.python worked on ubuntu but on macos nix has decided to rebuild a vast amount. I guess there there are cached builds for ubuntu but not macos?
