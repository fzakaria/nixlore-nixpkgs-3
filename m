From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE - no audio devices listed
Date: Sun, 29 Oct 2017 18:21:14 +0000
Message-ID: <29056.c340282801@nixpkgs.nixlore.dev>
In-Reply-To: <29056@nixpkgs.nixlore.dev>
References: <29056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29056#issuecomment-340282801
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting here as I think my issue is related; please let me know if it's not and I'll raise a new one. I'm using 17.09. I have audio but can't adjust the volume. In installed plasma-pa in the hope that would help but trying to access that from a panel I see the below:

![selection_006](https://user-images.githubusercontent.com/2401853/32146842-80d8ad3c-bcd5-11e7-8c17-2791703b0295.png)

For ease of reference I'll paste the text of that error below too:

    Error loading QML file: file:///nix/store/ds28v5kapyra43xz3rn4w0jgb9gbj5jl-plasma-pa-5.10.5/share/plasma/plasmoids/org.kde.plasma.volume/contents/ui/main.qml:29:1: module "org.kde.plasma.private.volume" is not installed

I can't see a nix package I can install that would seem to satisfy that.
