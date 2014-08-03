From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim, gtk-exe-env, qt-plugin-env: Add input method modules for GTK+ and Qt
Date: Sun, 03 Aug 2014 08:21:46 +0000
Message-ID: <3275.c50984905@nixpkgs.nixlore.dev>
In-Reply-To: <3275@nixpkgs.nixlore.dev>
References: <3275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3275#issuecomment-50984905
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Twey Uim itself contains only `direct`, `latain`, `skk` input methods. Supporting other IMs, such as Anthy or Canna, requires external libraries. Writing Nix expressions for those libraries is future work.
