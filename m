From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make openvpn work with networkmanagerapplet
Date: Fri, 10 May 2013 22:44:10 +0000
Message-ID: <518.c17748430@nixpkgs.nixlore.dev>
In-Reply-To: <518@nixpkgs.nixlore.dev>
References: <518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518#issuecomment-17748430
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In code, it's actually looking for libs in LIBDIR, which is a path set in configuration phase (maybe I'm missing some big picture here)
