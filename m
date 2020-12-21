From: "lah7" <lah7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Mon, 21 Dec 2020 12:46:37 +0000
Message-ID: <82609.c748956132@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-748956132
X-GitHub-Login: lah7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Developer of the Polychromatic app here - just thought I'd let you know:

* The new codebase is now in `master`.
* It is no longer blocked by  openrazer/openrazer#888 (persistence feature was merged in OpenRazer `master` now, but this app no longer _needs_ it anyway)
* The application is now a PyQt5 app, so the [dependencies have changed](https://polychromatic.app/docs/dependencies/#v100).
* Some metadata (package description) [has changed](https://github.com/polychromatic/polychromatic/blob/master/debian/control#L26-L28) as the project's scope is evolving.

At time of writing:

* Consider this codebase alpha quality, with a version string of v0.6.0, but may work better then v0.3.12 for certain types of hardware.
* Bugs expected, since extensive testing on many distros/environments hasn't started.
* Has one feature regression from v0.3.12 (custom effect editor), but this should be restored _soon_.
