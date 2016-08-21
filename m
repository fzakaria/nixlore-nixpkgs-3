From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala shouldn't have a default version
Date: Sun, 21 Aug 2016 17:45:22 +0000
Message-ID: <17869.c241271088@nixpkgs.nixlore.dev>
In-Reply-To: <17869@nixpkgs.nixlore.dev>
References: <17869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17869#issuecomment-241271088
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've PRed the deprecation of the default namespace. I kept the current versions the same so it shouldn't lead to any recompilation I hope. The idea is that next time someone touches the package, they'll be aware of the specific vala version and will try to match it to their glib of choice so the problem will sort itself out over time.
