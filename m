From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch and bindings to ruby
Date: Sat, 31 Oct 2020 09:06:29 +0000
Message-ID: <43965.c719906702@nixpkgs.nixlore.dev>
In-Reply-To: <43965@nixpkgs.nixlore.dev>
References: <43965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43965#issuecomment-719906702
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this today. We are building the notmuch ruby binaries but we are never packaging them. They are just being discarded at the end of the build. I am not familiar with the ruby tooling to figure out how to install them properly. I can probably botcher it somehow...
