From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 16:31:02 +0000
Message-ID: <53139.c453761022@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453761022
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't know it's possible to change internal options

I have no idea if it is actually possible because `internal` does not seem to be documented.

> it results the same behaviour

Does the new Fontconfig file at least appear in `/etc/fonts/conf.d`? That would at least tell us if setting the option is effective.
