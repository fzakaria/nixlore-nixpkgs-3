From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fromXML builtin?
Date: Sun, 10 Mar 2019 11:18:29 +0000
Message-ID: <57239.c471278766@nixpkgs.nixlore.dev>
In-Reply-To: <57239@nixpkgs.nixlore.dev>
References: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-471278766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I suppose the best way _for now_ is to use some generic xml2json with `builtins.fromJSON`.
