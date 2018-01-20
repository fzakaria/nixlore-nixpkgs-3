From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 14:53:00 +0000
Message-ID: <34080.c359176908@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359176908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest merging your fix along with a comment/reference to this issue. Whoever wants to reduce the closure size can then look into multiple-outputs.
