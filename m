From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Wed, 30 Jan 2019 07:49:42 +0000
Message-ID: <53451.c458845121@nixpkgs.nixlore.dev>
In-Reply-To: <53451@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#issuecomment-458845121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gappsWrapperArgs are only available in the fixup phase. I fixed that
and now it adds the desktop schemacs correctly.
I cannot test this because I don't have a license, so please @christoph00 test again.
