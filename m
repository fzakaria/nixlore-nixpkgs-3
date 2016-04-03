From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Sun, 03 Apr 2016 21:46:01 +0000
Message-ID: <8650.c205060988@nixpkgs.nixlore.dev>
In-Reply-To: <8650@nixpkgs.nixlore.dev>
References: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-205060988
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Agreed.
@geraldus I'm sad to say that I don't use Nix for Android development at the moment :( It wasn't really practical.

I recently became aware of `buildFHSChrootEnv`. Maybe it is a good idea to have Android Studio running inside of a 'normal' FHS chroot where tools like `android` and `mksdcard` and binaries that will reside in your home dir can operate properly. It isn't the ideal solution, but it might be a practical one?
