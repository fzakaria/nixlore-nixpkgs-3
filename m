From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 13 Jun 2020 03:19:25 +0000
Message-ID: <19231.c643560633@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-643560633
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj tearing was driving me mad when using XMonad. Picom did not solve the issue. I just applied all the workarounds suggested here, only enabling `DRI 2` + `TearFree` worked (regardless of Picom being enabled). Interestingly, there seems to be no tearing on Wayland though. Sadly I'm too attached to my XMonad to give up XOrg just yet...
