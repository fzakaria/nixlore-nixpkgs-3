From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove libfreetype.so from adoptopenjdk's derivation.
Date: Sat, 16 Mar 2019 13:05:27 +0000
Message-ID: <57750.c473528556@nixpkgs.nixlore.dev>
In-Reply-To: <57750@nixpkgs.nixlore.dev>
References: <57750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57750#issuecomment-473528556
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unfamiliar with Nixos policy on which is preferable:
(i) force adoptopenjdk to depend on the NixOS freetype
(ii) allow adoptopenjdk to depend on its own freetype, but do not expose that to adoptopenjdk's reverse dependencies

This PR implements (i).
