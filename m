From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 1.1.6-1 -> 1.2.2-1
Date: Sun, 08 Sep 2019 07:56:37 +0000
Message-ID: <68274.c529179558@nixpkgs.nixlore.dev>
In-Reply-To: <68274@nixpkgs.nixlore.dev>
References: <68274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68274#issuecomment-529179558
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lightdiscord if you have some more time could you use the provided desktop file?

worldofpeace mentioned it after the last upgrade in https://github.com/NixOS/nixpkgs/pull/65315#issuecomment-514825547
> After merging this I noticed that the archive includes a desktop file that's more complete than the one we generate.
> 
> ```
> [Desktop Entry]
> Name=ProtonMail Bridge
> GenericName=ProtonMail Bridge for Linux
> Comment=The Bridge is an application that runs on your computer in the background and seamlessly encrypts and decrypts your mail as it enters and leaves your computer.
> Exec=protonmail-bridge
> Icon=/usr/share/icons/protonmail/ProtonMail_Bridge.svg
> Type=Application
> Version=1.0
> Terminal=false
> Categories=Utility;Security;Network;Email
> ```
> 
> Though those paths would need to be patched with `substitute`.
