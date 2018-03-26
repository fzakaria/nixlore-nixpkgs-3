From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Mon, 26 Mar 2018 16:32:34 +0000
Message-ID: <37703.c376228853@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-376228853
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, the `SAL_USE_VCLPLUGIN=gen` workaround fixes it too.

Is there a preferred way to go for fixing this, between fixing `glib` and adding this variable to the environment through a wrapper? Or just waiting for `glib` / `libreoffice` to release a fixed version, as it's not a real blocker?
