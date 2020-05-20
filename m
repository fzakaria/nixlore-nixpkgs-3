From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expose gcov, gcc-ar, gcc-ranlib and others gcc tools in gcc-wrapper (fixes #86272)
Date: Wed, 20 May 2020 02:49:46 +0000
Message-ID: <88202.c631202900@nixpkgs.nixlore.dev>
In-Reply-To: <88202@nixpkgs.nixlore.dev>
References: <88202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88202#issuecomment-631202900
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out what the bintools wrapper does, which puts the unwrapped stuff on the PATH but with lower priority.

I don't know whether that's any better/worse than this, but it would be nice if they both worked consistently, whatever way we choose.
