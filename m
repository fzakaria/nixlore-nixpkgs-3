From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: use ibus from i18n.inputMethod
Date: Sun, 04 Mar 2018 05:53:35 +0000
Message-ID: <33731.c370204312@nixpkgs.nixlore.dev>
In-Reply-To: <33731@nixpkgs.nixlore.dev>
References: <33731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33731#issuecomment-370204312
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2061f1c8f1f8e82814b80c3ab2bcfa46613b65f4 is good to go but do we also need 16e43d9, instead of letting users enable ibus as they need it? I am mostly concerned about how it fits into the NixOS module system – as fair as I can tell, no other desktop environment does this.

**Edit:** GNOME Shell logs an [error](https://github.com/GNOME/gnome-shell/blob/3.26.2/js/misc/ibusManager.js#L77) but seems to work regardless.
