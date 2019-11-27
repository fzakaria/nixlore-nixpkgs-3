From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 23:46:07 +0000
Message-ID: <74373.c559287879@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#issuecomment-559287879
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot to mention the gobject-introspection setup hook doesn't work with stictDeps which is default in buildPython.

You need to set `strictDeps = false;`.
