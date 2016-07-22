From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: evilwm-1.1.1
Date: Fri, 22 Jul 2016 10:19:10 +0000
Message-ID: <17104.c234508876@nixpkgs.nixlore.dev>
In-Reply-To: <17104@nixpkgs.nixlore.dev>
References: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104#issuecomment-234508876
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, `sed -i -e command` is potentially safer than plain `sed -i command`, as `-i` takes an optional argument specifying a backup extension ...
