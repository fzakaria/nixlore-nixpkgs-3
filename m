From: "ilius" <ilius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase: qmake binary is not linked to ~/.nix-profile/bin/
Date: Thu, 08 Nov 2018 10:13:27 +0000
Message-ID: <49847.c436942975@nixpkgs.nixlore.dev>
In-Reply-To: <49847@nixpkgs.nixlore.dev>
References: <49847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49847#issuecomment-436942975
X-GitHub-Login: ilius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess build tools like qmake, make, gcc and g++ are not meant to be run outside nix packages in Nix world (like we compile programs in typical Linux distros)
I that correct?
