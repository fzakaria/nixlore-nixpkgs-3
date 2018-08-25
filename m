From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Sat, 25 Aug 2018 18:52:27 +0000
Message-ID: <45571.c415989291@nixpkgs.nixlore.dev>
In-Reply-To: <45571@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#issuecomment-415989291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message was now addressed, I have one more concern though. As I wrote in the removal PR:

> Eventually, we will probably move it to top-level when gnome2 gets removed (#39976).

We might want to move it now, so the users that still use it do not have to fix that second time. Do you think that moving it to top-level is a good idea? Or should we create a new `unmantained`/`abandoned-by-upstream` attribute set?
