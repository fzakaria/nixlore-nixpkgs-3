From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 43.0.4 -> 44.0
Date: Mon, 29 Feb 2016 10:36:07 +0000
Message-ID: <12646.c190146965@nixpkgs.nixlore.dev>
In-Reply-To: <12646@nixpkgs.nixlore.dev>
References: <12646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12646#issuecomment-190146965
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case somebody have the same issue and reach this page, the new font matching can be disabled in `about:config` by setting `gfx.font_rendering.fontconfig.fontlist.enabled` to `false`.
The issue [will be fixed](https://bugzilla.mozilla.org/show_bug.cgi?id=1243226) in firefox 45.
