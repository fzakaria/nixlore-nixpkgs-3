From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 04 Aug 2020 05:37:09 +0000
Message-ID: <63720.c668389875@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668389875
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell Thanks, if it works like that for you, then my hypothesis about the version requirement is likely to be wrong. Upon further investigation, turned out I was running a really old version, 1.20190925; turns out I hadn't managed to successfully change the channel from 2020-03 to unstable. I'm having some trouble upgrading (a library named Trifecta-2.1 fails tests), but once I manage to do that, I'll test again.
