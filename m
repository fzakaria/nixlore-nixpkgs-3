From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-gtk fails to start (ValueError: Namespace Notify not available)
Date: Thu, 06 Jun 2019 19:51:40 +0000
Message-ID: <62747.c499642158@nixpkgs.nixlore.dev>
In-Reply-To: <62747@nixpkgs.nixlore.dev>
References: <62747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62747#issuecomment-499642158
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that's a consequence of #56943. Setting `strictDeps = false;` to the derivation should fix it.
