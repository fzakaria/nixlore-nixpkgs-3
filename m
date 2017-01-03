From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.11.30 -> 1.11.35
Date: Tue, 03 Jan 2017 16:21:09 +0000
Message-ID: <21611.c270153684@nixpkgs.nixlore.dev>
In-Reply-To: <21611@nixpkgs.nixlore.dev>
References: <21611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21611#issuecomment-270153684
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past (b2d9b48) I moved `awscli` to `python-packages.nix` because it is used as a library as well and therefore I removed the `namePrefix`. This was added back in 323eb0649929d1580ba1f8cc5812dba33f9e354b because when it is used as an application we typically do not include the prefix.
