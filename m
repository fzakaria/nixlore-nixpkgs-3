From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Sat, 04 Mar 2017 15:46:21 +0000
Message-ID: <23438.c284159532@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-284159532
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm not even sure if there is a way to write packages such that they behave the same under wheel and non-wheel method, without explicitly checking if building a wheel.
