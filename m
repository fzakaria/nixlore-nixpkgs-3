From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Wed, 18 Dec 2019 10:10:58 +0000
Message-ID: <75007.c566966164@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-566966164
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I was thinking what is going on with the natural scrolling lately. I want to enable natural scrolling on touchpad but not on mouse.

Whatever option I use (either `inputClassSections` or `extraConfig`), it is not applied to the end of the config file, so last `Section "InputClass"` (the one comes from libinput option) seems always overriding it.
