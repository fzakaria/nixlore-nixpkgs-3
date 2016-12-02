From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Fri, 02 Dec 2016 01:40:10 +0000
Message-ID: <20843.c264349943@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264349943
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're tracking master, local builds are expected (depending on the state of the cache at the time you issue the build command), but not if the packages in question are available in cache, as is the case for ntp right now.
