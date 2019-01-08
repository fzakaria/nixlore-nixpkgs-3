From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Tue, 08 Jan 2019 21:25:17 +0000
Message-ID: <53532.c452457019@nixpkgs.nixlore.dev>
In-Reply-To: <53532@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#issuecomment-452457019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like glib is not linked, try adding `dependency('glib-2.0')` to https://github.com/gnunn1/tilix/blob/a6ea2cb08481710218de06bb55cc5d03ad3e1476/meson.build#L113

Same errors
