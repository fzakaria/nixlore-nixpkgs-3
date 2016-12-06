From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygtk build is broken
Date: Tue, 06 Dec 2016 15:24:32 +0000
Message-ID: <20943.c265177973@nixpkgs.nixlore.dev>
In-Reply-To: <20943@nixpkgs.nixlore.dev>
References: <20943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20943#issuecomment-265177973
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh may be
```
configurePhase = attrs.configurePhase or '' runHook ....
```
will works better?
