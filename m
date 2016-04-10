From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mupen64plus fails to build on 16.03
Date: Sun, 10 Apr 2016 14:49:39 +0000
Message-ID: <14569.c207995391@nixpkgs.nixlore.dev>
In-Reply-To: <14569@nixpkgs.nixlore.dev>
References: <14569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14569#issuecomment-207995391
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried both that and `std=gnu89`; they fix the inline errors but the build still fails with an undefined reference error, at that point my motivation ran out.
