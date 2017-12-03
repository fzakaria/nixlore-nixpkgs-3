From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sun, 03 Dec 2017 07:35:46 +0000
Message-ID: <24986.c348746287@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-348746287
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get the tests working, and while I got them to run, they do not run successfully.

To get the tests working I replaced ```killall``` with ```pkill -x```, added a locale setting `LC_ALL = "en_US.UTF-8"`, and added ```python3.pkgs.nose```. The tests are now runnable but produce a mass of errors so I left them them disabled for now.
