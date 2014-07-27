From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liquidfun fix
Date: Sun, 27 Jul 2014 20:05:19 +0000
Message-ID: <3373.c50284116@nixpkgs.nixlore.dev>
In-Reply-To: <3373@nixpkgs.nixlore.dev>
References: <3373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3373#issuecomment-50284116
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this url might make problems in the near future since github downloads change hashes IIRC. what about using fetchgithub (iElectric was talking about it)?

url="https://github.com/google/liquidfun/releases/download/v${version}/${name}";
