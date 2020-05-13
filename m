From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enlightenment: module uses import-from-derivation
Date: Wed, 13 May 2020 14:35:16 +0000
Message-ID: <87678.c628031666@nixpkgs.nixlore.dev>
In-Reply-To: <87678@nixpkgs.nixlore.dev>
References: <87678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87678#issuecomment-628031666
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, the reaction to security reports in that thread makes me even more wary to be installing this binary as setuid root silently in a module...

But hopefully it will simplify the derivation and allow the module/test to avoid IFD.
