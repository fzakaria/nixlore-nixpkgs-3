From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac build is impure when it probably doesn't need to be
Date: Sun, 09 Apr 2017 05:09:14 +0000
Message-ID: <24734.c292764587@nixpkgs.nixlore.dev>
In-Reply-To: <24734@nixpkgs.nixlore.dev>
References: <24734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24734#issuecomment-292764587
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's mainly to compile the .xib files into .nibs. It's definitely not trivial functionality anyway. Would it be possible to make like a wrapper of ```/usr/bin/ibtool```?
