From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Do not depend on pangox_compat
Date: Thu, 19 Dec 2019 02:30:59 +0000
Message-ID: <75909.c567303161@nixpkgs.nixlore.dev>
In-Reply-To: <75909@nixpkgs.nixlore.dev>
References: <75909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75909#issuecomment-567303161
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even trying to remove `libpangox-1.0.so.0` with patchelf on anydesk might break it?
I'm not sure if it actually depended on it, or if this was just from `gtkglext`.
