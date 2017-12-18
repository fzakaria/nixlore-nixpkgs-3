From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inconsolata: 1.010 -> inherit google-fonts
Date: Mon, 18 Dec 2017 22:33:44 +0000
Message-ID: <31960.c352579666@nixpkgs.nixlore.dev>
In-Reply-To: <31960@nixpkgs.nixlore.dev>
References: <31960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31960#issuecomment-352579666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

volth wrote:
> Why this is removed?
> It is here for #27754

@volth if somebody updates `google-fonts` this derivation might break. Updating derivations should not have unexpected side effects in other places.
