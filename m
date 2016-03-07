From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zita-resampler: compilation not deterministic
Date: Mon, 07 Mar 2016 21:53:10 +0000
Message-ID: <13662.c193471457@nixpkgs.nixlore.dev>
In-Reply-To: <13662@nixpkgs.nixlore.dev>
References: <13662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13662#issuecomment-193471457
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From grepping nixpkgs, it seems the common approach is to just strip `march=native` outright, but there's also the possibility of setting a generic march/mtune depending on the target architecture.
