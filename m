From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio can't work with read-only sdk from nixstore
Date: Fri, 22 Apr 2016 21:18:57 +0000
Message-ID: <14903.c213591942@nixpkgs.nixlore.dev>
In-Reply-To: <14903@nixpkgs.nixlore.dev>
References: <14903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-213591942
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution I've found is to use this [nix-shell](http://p.tarn-vedra.de/nixos-android.nix.html) configuration. Download both android-studio and android-sdk from google and run it. Also I've told android-studio that my android-sdk is located in a folder of extracted android-sdk I've downloaded from google.
