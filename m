From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Thu, 27 Dec 2018 02:18:04 +0000
Message-ID: <43150.c450056940@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one problem I did run into was with `hicolor-icon-theme`, as mentioned above. The documentation makes it sound like all you need to do is add this as a `buildInput` and icons should be visible. However, it doesn't look like the `hicolor-icon-theme` derivation actually contains any icons. Instead I had to use `gnome3.adwaita-icon-theme`.

Actually, nowadays I just prefer to let users install an icon theme of their own choosing.
