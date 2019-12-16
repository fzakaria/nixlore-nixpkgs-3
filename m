From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Mon, 16 Dec 2019 09:59:00 +0000
Message-ID: <66755.c565989142@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-565989142
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed package `glxinfo` from Nix. Trying to run:

    name of display: :0
    Error: couldn't find RGB GLX visual or fbconfig

Removed it & installed `mesa-utils` in Ubuntu. Both `glxinfo` and `glxgears` work fine.
