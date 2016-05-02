From: "Radivarig" <Radivarig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Mon, 02 May 2016 15:35:24 +0000
Message-ID: <8650.c216269690@nixpkgs.nixlore.dev>
In-Reply-To: <8650@nixpkgs.nixlore.dev>
References: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-216269690
X-GitHub-Login: Radivarig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, when I run `android` from `androidsdk` package, I can't install or update. It shows error: `Failed to create directory /nix/store/...-android-sdk-24.4/libexec/android-sdk-linux/temp` by trying to make directory `temp`.
