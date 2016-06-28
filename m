From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] canceled
Date: Tue, 28 Jun 2016 08:22:02 +0000
Message-ID: <16567.c228983760@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567#issuecomment-228983760
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm

I've cleaned up the package per your suggestions and tested the flags again and made sure they really are necessary.

Regarding the name, I'm not sure exactly how the version parser works so I've followed the naming convention from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/portaudio/svn-head.nix . If still insufficient, could you please suggest an alternative that differentiates point releases (5.0.1) and svn trunk releases (r986)?

Thanks
