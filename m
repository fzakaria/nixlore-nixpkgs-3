From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseeffects can't find most of its plugins
Date: Sun, 28 Apr 2019 19:03:34 +0000
Message-ID: <60383.c487406564@nixpkgs.nixlore.dev>
In-Reply-To: <60383@nixpkgs.nixlore.dev>
References: <60383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60383#issuecomment-487406564
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some bisecting I found https://github.com/NixOS/nixpkgs/pull/57309 to be the cause of this, reverting it fixes it. I'm not entirely sure why that is though, investigating..
