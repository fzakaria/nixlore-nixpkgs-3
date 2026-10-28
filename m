From: "kugel-" <kugel-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Wed, 28 Oct 2026 07:06:48 +0000
Message-ID: <85866.c6462925099@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-6462925099
X-GitHub-Login: kugel-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this one one of my Ubuntu 24.04 systems. The other system (same base OS + KDE version) is doing fine. The good system uses amdgpu while the bad one has Intel graphics. I don't know of any other relevant difference.
