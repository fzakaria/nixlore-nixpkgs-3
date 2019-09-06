From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 19:12:32 +0000
Message-ID: <68185.c528979429@nixpkgs.nixlore.dev>
In-Reply-To: <68185@nixpkgs.nixlore.dev>
References: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185#issuecomment-528979429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe these icons are part of Inkscape. Possibly issue with gdk-pixbuf loaders – though, I cannot reproduce it within plain xterm session.

What desktop environment are you running? Does adding `wrapGAppsHook` to Inkscape’s `nativeBuildInputs` help?
