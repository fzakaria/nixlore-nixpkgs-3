From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android emulator crashes when launched from Android Studio FHS environment
Date: Sat, 16 Nov 2019 21:53:16 +0000
Message-ID: <70844.c554677808@nixpkgs.nixlore.dev>
In-Reply-To: <70844@nixpkgs.nixlore.dev>
References: <70844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70844#issuecomment-554677808
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bani if you don't have Nix installed this is the wrong issue tracker as changes to the Nix package only affect Nix(OS) users (not the upstream Android Studio package from Google or the downstream package of your Linux distribution).

If you're using the official package from the website: https://developer.android.com/studio/
You should be able (IIRC) to create a bug report by selecting `Help -> Submit Feedback` (from the menu bar of Android Studio).
If you install Android Studio via your package manager you should probably use your distribution's issue tracker first / contact the maintainer: https://repology.org/project/android-studio/versions
