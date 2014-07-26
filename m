From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix e18 cpufreq module: set setuid to freqset
Date: Sat, 26 Jul 2014 11:48:38 +0000
Message-ID: <3369.c50232001@nixpkgs.nixlore.dev>
In-Reply-To: <3369@nixpkgs.nixlore.dev>
References: <3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3369#issuecomment-50232001
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this line bothers me `ln -sv /var/setuid-wrappers/e18_freqset $CPUFREQ_DIRPATH/freqset` why can't you do this in module?
