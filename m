From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Sat, 18 Apr 2020 20:29:31 +0000
Message-ID: <85515.c615941728@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-615941728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I mostly worked on the setups of modules. But pretty sure this was working before. If I add `gobject-introspection` to `nativeBuildInputs` the number of entries in `GI_TYPELIB_PATH` goes from 20 to 50 but still no ibus. Weird.
