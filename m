From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Sat, 16 Dec 2017 02:00:34 +0000
Message-ID: <32695.c352152583@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352152583
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I think it'd be very burdensome to maintain.

Fixing double build isn't very important as Java projects build fast. Could be fixed by replacing project files with some dummies so that plugins would trigger and package a fake jar (`package` presumably being the only phase we're interested in).
