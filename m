From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift, localtime can't talk to geoclue
Date: Sat, 08 Sep 2018 15:06:10 +0000
Message-ID: <44725.c419649324@nixpkgs.nixlore.dev>
In-Reply-To: <44725@nixpkgs.nixlore.dev>
References: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725#issuecomment-419649324
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably the geoclue default agent, which we're using because you have to have one, and which tries to ask for permission for an app to get the location. On KDE at least it displays a popup, possibly it doesn't work as well on your DE.
