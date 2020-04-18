From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Sat, 18 Apr 2020 15:36:00 +0000
Message-ID: <85451.c615891013@nixpkgs.nixlore.dev>
In-Reply-To: <85451@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#issuecomment-615891013
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `LD_LIBRARY_PATH` is a hack and should generally be discouraged. Couldn't you use `patchelf` and patch the rpath of the teams binary instead?
