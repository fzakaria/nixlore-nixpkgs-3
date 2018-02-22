From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Thu, 22 Feb 2018 23:20:51 +0000
Message-ID: <34957.c367856807@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367856807
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't use syncthing anymore and maybe I'm forgetting something, but couldn't we just remove `useInotify` with `mkRemovedOptionModule` and add a notice there how to enable inotify? This will print a warning on evaluation that useInotify won't have an effect anymore. This should then also be mentioned in the release notes.
