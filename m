From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications do not have menu icons
Date: Mon, 28 Nov 2016 14:21:32 +0000
Message-ID: <20696.c263282720@nixpkgs.nixlore.dev>
In-Reply-To: <20696@nixpkgs.nixlore.dev>
References: <20696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20696#issuecomment-263282720
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess there is one package missing somewhere (system profile, the kde5 wrapper, ...) but I don't know which one. Any idea?

`kdeWrapper` is designed so that it is not necessary to install any packages into the profile. I checked the wrapper for `kcalc`, and the wrapper does set `XDG_DATA_DIRS` correctly, so the Breeze icons should be found. However, I cannot reproduce this issue yet; I will try again from a clean VM later.
