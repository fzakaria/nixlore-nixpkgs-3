From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyamlcpp: don't use multiple outputs
Date: Tue, 25 Feb 2020 09:18:49 +0000
Message-ID: <81004.c590765037@nixpkgs.nixlore.dev>
In-Reply-To: <81004@nixpkgs.nixlore.dev>
References: <81004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81004#issuecomment-590765037
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really liking this as we would ship the development headers for everyone using the lib. IIRC there was some discussions a few years ago about exactly this and I thought we fixed this. I'll look into this again.
