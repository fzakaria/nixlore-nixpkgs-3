From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Tue, 08 Jan 2019 20:45:08 +0000
Message-ID: <53532.c452445084@nixpkgs.nixlore.dev>
In-Reply-To: <53532@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#issuecomment-452445084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like glib is not linked, try adding `dependency('glib-2.0')` to https://github.com/gnunn1/tilix/blob/a6ea2cb08481710218de06bb55cc5d03ad3e1476/meson.build#L113
