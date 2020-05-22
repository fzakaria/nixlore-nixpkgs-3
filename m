From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: bolt-0.8: 6 advisories
Date: Fri, 22 May 2020 08:12:49 +0000
Message-ID: <88273.c632561360@nixpkgs.nixlore.dev>
In-Reply-To: <88273@nixpkgs.nixlore.dev>
References: <88273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88273#issuecomment-632561360
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All false positive due to a name collision. They are for the [Bolt CMS](https://github.com/bolt/bolt), but `bolt-0.8` is [bolt](https://gitlab.freedesktop.org/bolt/bolt), a Thunderbolt 3 device manager.
