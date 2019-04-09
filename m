From: "willtim" <willtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.1.5 -> 2.2.0 (#53643) - QT5 version
Date: Tue, 09 Apr 2019 10:10:22 +0000
Message-ID: <59108.c481189772@nixpkgs.nixlore.dev>
In-Reply-To: <59108@nixpkgs.nixlore.dev>
References: <59108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59108#issuecomment-481189772
X-GitHub-Login: willtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build it locally on `x86_64`. However, some pulseaudio bug crashes the virtual box, where I execute mixxx. @willtim could you successfully run it?

I can successfully run it yes, but QT5 does have a lot of dynamic runtime dependencies and I cannot be 100% confident that it will still run without some any other QT5 app in my environment (!)
The porting to QT5 was fairly mechanical and straightforward though.
