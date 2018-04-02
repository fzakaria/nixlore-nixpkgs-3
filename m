From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todiff: init at 0.4.0
Date: Mon, 02 Apr 2018 16:23:54 +0000
Message-ID: <38081.c377969171@nixpkgs.nixlore.dev>
In-Reply-To: <38081@nixpkgs.nixlore.dev>
References: <38081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38081#issuecomment-377969171
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on aarch64 appears to be due to a timeout during the build of rustc, so I'm not really sure whether it actually builds correctly there (as I don't have any access to an aarch64 machine), but I guess it does, as there's nothing special in `todiff` and eg. `cargo` is available on linux + darwin.
