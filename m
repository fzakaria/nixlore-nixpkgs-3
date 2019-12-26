From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Thu, 26 Dec 2019 00:28:41 +0000
Message-ID: <76437.c568940816@nixpkgs.nixlore.dev>
In-Reply-To: <76437@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#issuecomment-568940816
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I used to do to support Bumblebee:
https://github.com/lovesegfault/dotfiles/blob/1a4049e2454543e6f3b856b64432fa63a38d447e/bin/wm#L33-L42

It worked fine at finding an appropriate GPU and forcing it as the Sway one.
