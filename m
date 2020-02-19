From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` command not updating (possible libutempter problem)
Date: Wed, 19 Feb 2020 05:17:35 +0000
Message-ID: <80302.c588040644@nixpkgs.nixlore.dev>
In-Reply-To: <80302@nixpkgs.nixlore.dev>
References: <80302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80302#issuecomment-588040644
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discovered that this *is* actually related to a problem in the `utempter` package. It's been reported here: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=869617, and I came to nearly the same fix myself before finding that. Should I apply a patch to the nixpkgs version of utempter?
