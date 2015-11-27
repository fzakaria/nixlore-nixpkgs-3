From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: matplotlib: add needed inputs and set framework flag for darwin
Date: Fri, 27 Nov 2015 10:59:40 +0000
Message-ID: <10542.c160114459@nixpkgs.nixlore.dev>
In-Reply-To: <10542@nixpkgs.nixlore.dev>
References: <10542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10542#issuecomment-160114459
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

I don't know darwin and its Nix integration too deeply to understand if there's any benefits for building Python also as a framework. If there isn't maybe then we should ask matplotlib to add build-time option for disabling that check. I recall trying matplotlib Aqua integration, but I have not tried Qt or TCL/TK integrations (I'm just scripting graphs or using it with Jupyter notebook).
