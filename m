From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark 2.4.4 build broken
Date: Fri, 19 Jan 2018 02:05:59 +0000
Message-ID: <34003.c358844544@nixpkgs.nixlore.dev>
In-Reply-To: <34003@nixpkgs.nixlore.dev>
References: <34003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34003#issuecomment-358844544
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only affecting `17.09` and I hacked up a fix that will go out once https://hydra.nixos.org/build/67774884#tabs-constituents finishes.

@dtzWill @jtojnar Thanks for pointing out the proper fix.
 I reverted my hacky fix and backported https://github.com/NixOS/nixpkgs/pull/33477 instead.
