From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fribidi download source is gone
Date: Fri, 15 Dec 2017 14:52:47 +0000
Message-ID: <32709.c352024755@nixpkgs.nixlore.dev>
In-Reply-To: <32709@nixpkgs.nixlore.dev>
References: <32709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32709#issuecomment-352024755
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `autoreconfHook` to nativeBuildInputs?

As mentioned on the graphviz issue, git exports often lack generated files like `configure`.

If this works, please submit it as a PR!
