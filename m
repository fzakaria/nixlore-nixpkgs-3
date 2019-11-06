From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-boxes: add glib-networking
Date: Wed, 06 Nov 2019 00:31:29 +0000
Message-ID: <72853.c550086487@nixpkgs.nixlore.dev>
In-Reply-To: <72853@nixpkgs.nixlore.dev>
References: <72853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72853#issuecomment-550086487
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I trust this makes sense if you both are on board, but I was under the impression we intentionally didn't add glib-networking in favor of using a nixos module to make it available at runtime.

(not sure why, but presumably because it makes things work better ;))

Is that not the case, or can someone clarify if you don't mind?
I guess I am wondering why this should have glib-networking when we don't add it to "every gnome application making use of https" (which is many hehe).  Or maybe I've got some details/facts wrong?

Thanks!
