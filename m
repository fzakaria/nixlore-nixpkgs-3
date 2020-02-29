From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sat, 29 Feb 2020 22:23:11 +0000
Message-ID: <80936.c593000679@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-593000679
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue after an upgrade. The whole gl context is missing and `glxinfo` also screams 
`name of display: :1`
`Error: couldn't find RGB GLX visual or fbconfig`

This doesnt happen on the 19.09 channel
