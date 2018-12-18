From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicacy: init at 2.1.2
Date: Tue, 18 Dec 2018 02:59:48 +0000
Message-ID: <52409.c448079145@nixpkgs.nixlore.dev>
In-Reply-To: <52409@nixpkgs.nixlore.dev>
References: <52409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52409#issuecomment-448079145
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this was a limitation of `buildGoPackage` to not exposing this feature of stdenv. Historically we only had `name`, which is why most derivations are using it.
