From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPythonApplication: added withPackages
Date: Thu, 27 Feb 2020 09:50:22 +0000
Message-ID: <81157.r365542319@nixpkgs.nixlore.dev>
In-Reply-To: <81157@nixpkgs.nixlore.dev>
References: <81157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81157#pullrequestreview-365542319
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand you correctly, you want to add additional packages. Why not override the derivation and extend `propagatedBuildInputs`? Or is the goal here to provide a generic way applications can handle plugins?

In any case, any change in `mk-python-derivation` needs to include documentation.
