From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Sun, 26 Jul 2015 19:09:03 +0000
Message-ID: <9003.c125028557@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125028557
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka The ugly part is that it essentially requires testing against every game published (i.e. it works for my games, but not for @jagajaga's, there's also some fonts issue which I haven't observed). I find it more appealing than using runtime from the purist view though and welcome any additional testing. I'll update it against upstream, test again, make it opt-in and merge somewhere next week.
