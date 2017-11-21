From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Tue, 21 Nov 2017 14:17:37 +0000
Message-ID: <31891.c346039600@nixpkgs.nixlore.dev>
In-Reply-To: <31891@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#issuecomment-346039600
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably clean up the now-superfluous gsettings_desktop_schemas in various packages like [dconf-editor](https://github.com/NixOS/nixpkgs/commit/52eb0e0fbde795dc998158dac2e9ccef4f30f088).
