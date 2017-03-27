From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups-config broken with b8685dd (nixos-unstable)
Date: Mon, 27 Mar 2017 21:01:19 +0000
Message-ID: <24339.c289584867@nixpkgs.nixlore.dev>
In-Reply-To: <24339@nixpkgs.nixlore.dev>
References: <24339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24339#issuecomment-289584867
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat you are correct, cups-dymo does not build with cups 2.2 anymore. There were simply 2 issues which smashed together at the wrong time ;)
I will to upstream this issue and in the meantime patch the header with stdio includes where needed
