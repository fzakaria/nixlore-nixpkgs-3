From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hipchat is missing libstdc++.so.6
Date: Tue, 26 Apr 2016 20:55:31 +0000
Message-ID: <15013.c214883212@nixpkgs.nixlore.dev>
In-Reply-To: <15013@nixpkgs.nixlore.dev>
References: <15013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15013#issuecomment-214883212
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need `stdenv.cc.cc.lib`.
