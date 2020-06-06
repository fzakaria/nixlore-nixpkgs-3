From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Return a dummy derivation on unsupported platforms
Date: Sat, 06 Jun 2020 21:00:36 +0000
Message-ID: <88727.c640117591@nixpkgs.nixlore.dev>
In-Reply-To: <88727@nixpkgs.nixlore.dev>
References: <88727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88727#issuecomment-640117591
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't like `throw` as opposed to setting `meta.platforms`, the latter is far easier for a user to fix by themselves while being able to reuse a derivation.

I do agree it's a larger issue though and should be fixed in a more consistent manner.
