From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 6.5.1 -> 6.5.3
Date: Sat, 29 Feb 2020 21:38:29 +0000
Message-ID: <81083.c592997309@nixpkgs.nixlore.dev>
In-Reply-To: <81083@nixpkgs.nixlore.dev>
References: <81083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81083#issuecomment-592997309
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the great question, is a backport needed/possible?

@worldofpeace 

[6.5.3](https://support.gitkraken.com/release-notes/current/#version-653) seems to merely include a fix for a Windows Defender false positive, though there were some bug fixes for all platforms in [6.5.2](https://support.gitkraken.com/release-notes/current/#version-652).

Haven't done backports here before, but is there really anything significant required for them?
This is a leaf package so I can't see it causing too many issues.
