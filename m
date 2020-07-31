From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmigemo: init at 1.3e
Date: Fri, 31 Jul 2020 16:41:14 +0000
Message-ID: <81132.c667220139@nixpkgs.nixlore.dev>
In-Reply-To: <81132@nixpkgs.nixlore.dev>
References: <81132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81132#issuecomment-667220139
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building `cmigemo`, `curl` downloads a dictionary for cmigemo to convert words. But only `fetch*` nix functions can download something in sandbox. I think that is why ci failed.

I'm trying to fix it.
