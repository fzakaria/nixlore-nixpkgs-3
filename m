From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Sat, 09 Mar 2019 01:29:59 +0000
Message-ID: <54278.c471132503@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-471132503
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a solution or workaround for this?  I have a user of Termonad that is running into this:

https://github.com/cdepillabout/termonad/issues/107

Is setting the `GDK_PIXBUF_MODULE_FILE` in the wrapper the way to deal with this?
