From: "marmarek" <marmarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qubes-core-vchan-xen: init at 4.1.2
Date: Tue, 01 Oct 2019 21:02:27 +0000
Message-ID: <70204.c537229139@nixpkgs.nixlore.dev>
In-Reply-To: <70204@nixpkgs.nixlore.dev>
References: <70204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70204#issuecomment-537229139
X-GitHub-Login: marmarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't uploaded my WIP version yet (I've got half into qrexec packaging), but I did improved makefile in qubes-core-vchan-xen upstream. On camp we've hit various issues about library paths (pkgconfig file, include etc). Now it's possible to put them in /lib /include etc, instead of /usr, with a `PREFIX=/`.
