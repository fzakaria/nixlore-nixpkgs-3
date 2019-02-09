From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Sat, 09 Feb 2019 13:19:25 +0000
Message-ID: <44059.c462043953@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-462043953
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp I'm assuming you setup rsyslog or something? Coming from any other distro this can be a bit of a surprise when you see logs continually grow...

Generally the answer is that applications should be switched to log to journald, but in the case of rsyslog obviously that isn't the answer.

I'm putting some thought into this, hopefully for 19.03

https://discourse.nixos.org/t/nixos-19-03-feature-freeze/1950/6?u=aanderse
