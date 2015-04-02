From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: prosody service - rename 'enabled' to 'enable'
Date: Thu, 02 Apr 2015 18:55:23 +0000
Message-ID: <7032.c89008504@nixpkgs.nixlore.dev>
In-Reply-To: <7032@nixpkgs.nixlore.dev>
References: <7032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7032#issuecomment-89008504
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one time I trust... reverted in eac32cf , sorry.

I'm so sorry for that! I still have to get used to testing nix stuff :-\

> Why do virtual hosts need an enable[d] option anyway? If you don't want a specific virtual host, just don't define it...

hm...you're right, we could remove that option :)
