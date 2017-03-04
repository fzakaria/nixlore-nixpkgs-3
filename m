From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Sat, 04 Mar 2017 16:17:10 +0000
Message-ID: <23438.c284161583@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-284161583
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pinged the maintainers of the packages to give you a chance to check if this impacts your package and then take appropriate actions. I'm not using all of these packages, but in my experience, this particular issue often leads to strange problems that packages cannot find their data files later. So feel free to ignore this if everything is fine.
