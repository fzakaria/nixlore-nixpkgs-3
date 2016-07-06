From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Playonlinux: ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
Date: Wed, 06 Jul 2016 08:35:19 +0000
Message-ID: <16748.c230711615@nixpkgs.nixlore.dev>
In-Reply-To: <16748@nixpkgs.nixlore.dev>
References: <16748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16748#issuecomment-230711615
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick fix for Play On Linux on stable would be to build it against wxPython30 instead of wxPython28. I'm not sure whether backporting the changes in https://github.com/NixOS/nixpkgs/pull/15764 will be easy.
