From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gtk-doc: 1.30 -> 1.29
Date: Tue, 28 May 2019 16:38:51 +0000
Message-ID: <62079.c496594329@nixpkgs.nixlore.dev>
In-Reply-To: <62079@nixpkgs.nixlore.dev>
References: <62079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62079#issuecomment-496594329
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at how `libical` uses `gtkdoc-fixxref` I don't think it's the correct paths it expects.
Locally I was able to make a patch to fix it, too late now though :smile:
So I don't think it was completely related to the `gtk-doc` bump, probably was bound to break.

Additionally `libpsl` docs were already broken because they weren't even installed.
