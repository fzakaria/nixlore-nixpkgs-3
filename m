From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sun, 20 Oct 2019 19:07:17 +0000
Message-ID: <71052.c544281927@nixpkgs.nixlore.dev>
In-Reply-To: <71052@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-544281927
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhillyerd I think I found a problem with this. If `-d` would be present in options this would not work. You can try to run `imwheel -d -d` which will start imwheel as a deamon. Same way `imwheel -d -d -d` works same way as `-d` so there is probably some negation going on. I personally feel that theit would be better to keep this as is but it's open to discussion.
