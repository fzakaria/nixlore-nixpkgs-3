From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Tue, 21 Apr 2020 20:03:40 +0000
Message-ID: <75007.c617384649@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-617384649
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @seqizz As long as you only want to configure a single device with `services.xserver.libinput`, you can add a `MatchProduct` (or similar) line to `services.xserver.libinput.additionalOptions`.

Yeah that looks like a valid option. Thanks for the suggestion :+1:
