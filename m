From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Adding support for Hungarian language
Date: Wed, 08 Feb 2017 11:55:19 +0000
Message-ID: <22535.c278308276@nixpkgs.nixlore.dev>
In-Reply-To: <22535@nixpkgs.nixlore.dev>
References: <22535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22535#issuecomment-278308276
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a separate language pack package and a wrapper sounds good. I just have to admit I have never tried doing that. Do you have any idea how much build time/size does a language cost?

Also, currently `default.nix` is for `libreoffice-fresh` and Hydra builds only `libreoffice-still`.
