From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Thu, 04 Jul 2019 17:14:29 +0000
Message-ID: <61054.c508542114@nixpkgs.nixlore.dev>
In-Reply-To: <61054@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#issuecomment-508542114
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily removed the `numpy-stl` dependency due to an upstream bug (loading binary STL files) only present when that library is available. Fallback codepath is slower, but works.
