From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Catalina 10.15 Beta
Date: Sat, 29 Jun 2019 10:18:30 +0000
Message-ID: <63918.c506946265@nixpkgs.nixlore.dev>
In-Reply-To: <63918@nixpkgs.nixlore.dev>
References: <63918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63918#issuecomment-506946265
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `/Users/Shared/Relocated Items` directory seems to contain files that the installer wasn’t sure what to do with. For me it has two directories: `Quarantine.lpdf` and `Security`. The first one appears to be a “localised pdf” bundle, and it contains PDFs in multiple languages with the following text:

> During your last Upgrade or Migration, some content could not be automatically moved into its expected location. When possible, we've preserved those documents in this folder.
>
> The following conditions occurred:
During the most recent Migration, we had some difficulty transferring certain files. Below is the list of files which encountered problems. Please review this list to see if any of these paths or documents are important to you, and if so, consider transferring them with AirDrop or a USB Stick.
>
> * Some files from "/private/var/empty" could not be transferred

The `Security` directory has the entire `/nix` in it, together with a couple of other files from `/usr` and `/System`.
