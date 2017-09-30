From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoinarmory segfaults in nixos-unstable
Date: Sat, 30 Sep 2017 19:38:06 +0000
Message-ID: <29956.c333331145@nixpkgs.nixlore.dev>
In-Reply-To: <29956@nixpkgs.nixlore.dev>
References: <29956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29956#issuecomment-333331145
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure, 0.96.3 works fine with `<nixpkgs>` from your original commit, i.e. e93fe9a1bde82b2d9892ea44be9b62d09ddc756f.

The vulnerability was related to fragmented backups.

Well, I guess I’ll just stay with Bitcoin Core. I just wanted to try this one. ¯\\\_(ツ)\_/¯
