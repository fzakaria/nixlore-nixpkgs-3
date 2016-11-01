From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freetype: include/freetype2 symlink
Date: Tue, 01 Nov 2016 08:31:29 +0000
Message-ID: <20035.c257513328@nixpkgs.nixlore.dev>
In-Reply-To: <20035@nixpkgs.nixlore.dev>
References: <20035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20035#issuecomment-257513328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was intended. There's a function for that `glib.flattenInclude`. It was just a hack to easily support packages that get the include levels incorrectly; there used to be several, I don't know why. Maybe there aren't any anymore...
