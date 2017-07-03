From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce redundant ways to inspect the platforms
Date: Mon, 03 Jul 2017 18:59:41 +0000
Message-ID: <27069.c312714762@nixpkgs.nixlore.dev>
In-Reply-To: <27069@nixpkgs.nixlore.dev>
References: <27069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27069#issuecomment-312714762
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the `Platform` suffix would be confusing to me, fwiw. `stdenv.build` would leave a lingering "what?" in my mind.
