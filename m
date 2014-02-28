From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3: Setup hook for gdk-pixbuf and gnome-icon-theme
Date: Fri, 28 Feb 2014 08:24:19 +0000
Message-ID: <1850.c36330252@nixpkgs.nixlore.dev>
In-Reply-To: <1850@nixpkgs.nixlore.dev>
References: <1850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1850#issuecomment-36330252
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to set $GDK_PIXBUF_MODULE_FILE so that it can be used elsewhere thus it's more general, and the loaders.cache content to be appended with >> which is also more general.
Yours might be more general because there are no hardcoded paths, but I don't think it's that necessary at the moment.
