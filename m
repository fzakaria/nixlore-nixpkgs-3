From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 05:59:14 +0000
Message-ID: <48695.c436513861@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-436513861
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's the updated version that fetches from Pypi and no longer does any overriding. Instead we choose the py2 or py3 from all-packages.nix.
