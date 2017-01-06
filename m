From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-gtk cannot start: "ImportError: cannot import name Gtk"
Date: Fri, 06 Jan 2017 19:22:05 +0000
Message-ID: <21717.c270982839@nixpkgs.nixlore.dev>
In-Reply-To: <21717@nixpkgs.nixlore.dev>
References: <21717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21717#issuecomment-270982839
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpdoyle  Could you report back the syncthing and syncthing-gtk versions you are using?

Edit: Never mind, I have just seen the traceback and can tell version 0.6.3 of syncthing-gtk is quite old. Let me try to backport a newer one for 16.09.
