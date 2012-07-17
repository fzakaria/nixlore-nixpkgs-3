From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xml catalogs
Date: Tue, 17 Jul 2012 06:54:29 +0000
Message-ID: <51.c7028034@nixpkgs.nixlore.dev>
In-Reply-To: <51@nixpkgs.nixlore.dev>
References: <51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51#issuecomment-7028034
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could put a generic `setup_hooks.sh` in `pkgs/build_support/xml_catalogs`, and find a clever way to reference it?

Yes, that would be a good solution, IMHO. It's fine to refer to it using relative paths, i.e. `../../../build-support/xml-catalogs` or something.
