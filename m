From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 14:10:34 +0000
Message-ID: <34080.c359174235@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359174235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be actually fixed quite easily: https://github.com/jtojnar/nixpkgs/tree/gir-abs-cairo Though there might be a problem with increased closure size?
