From: "boogewooge" <boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numerous games crashing on 19.09 exclusively
Date: Fri, 20 Dec 2019 12:09:24 +0000
Message-ID: <75776.c567903869@nixpkgs.nixlore.dev>
In-Reply-To: <75776@nixpkgs.nixlore.dev>
References: <75776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75776#issuecomment-567903869
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm keeping an older 19.03 generation alive for this purpose. There's also some hardware working on 19.03 which doesn't on 19.09. (https://github.com/NixOS/nixpkgs/issues/75774)

I've done what you suggested (except I learned that the `mkDefault` function had to be `mkForce` instead to override the option :) ). It worked! Every game I listed is running fine again on 19.09 with 19.03 channel mesa.
