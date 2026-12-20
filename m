From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch-ui: crashes with SIGABRT when opening file chooser dialog
Date: Sun, 20 Dec 2026 09:32:22 +0000
Message-ID: <531565.c7884268545@nixpkgs.nixlore.dev>
In-Reply-To: <531565@nixpkgs.nixlore.dev>
References: <531565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531565#issuecomment-7884268545
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically needs https://github.com/NixOS/nixpkgs/pull/271037, qt file chooser crashing on gnome is a known issue and all the patches we have aren't really in good shape (there is plenty of workarounds with explicit wrapping, none of those are actually *good* though)
