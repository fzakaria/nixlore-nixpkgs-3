From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find Firefox in GNOME on Fedora
Date: Thu, 27 Oct 2016 22:43:08 +0000
Message-ID: <19934.c256790587@nixpkgs.nixlore.dev>
In-Reply-To: <19934@nixpkgs.nixlore.dev>
References: <19934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19934#issuecomment-256790587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but you probably need to put in the default explicitly. Standard distros leave it empty and they probably rely on that to default to `/usr/local/share/:/usr/share/` as required by the XDG spec.
