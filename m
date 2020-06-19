From: "tteggel" <tteggel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluate the necessity of gdk-pixbuf-xlib
Date: Fri, 19 Jun 2020 19:56:53 +0000
Message-ID: <74272.c646838640@nixpkgs.nixlore.dev>
In-Reply-To: <74272@nixpkgs.nixlore.dev>
References: <74272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74272#issuecomment-646838640
X-GitHub-Login: tteggel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdk-pixbuf-xlib` is still needed by `pkgs/applications/virtualization/open-vm-tools` (VMWare guest support). See #90544.
