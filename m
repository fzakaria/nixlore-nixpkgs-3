From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: add a proper throw
Date: Sun, 04 Aug 2019 13:18:20 +0000
Message-ID: <65917.c518003219@nixpkgs.nixlore.dev>
In-Reply-To: <65917@nixpkgs.nixlore.dev>
References: <65917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65917#issuecomment-518003219
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 Looks much better to me than the workaround. (Sidenote, throwSystem's not documented in the nixpkgs manual.)

`throwSystem` is something that's defined here and also the electron expression.
But I don't think the detail @vcunat explained at https://github.com/NixOS/nixpkgs/commit/854b43404f5c3a62ca1aeafc34a6860980fb3dc1 and https://github.com/NixOS/nixpkgs/pull/65917#issuecomment-517986419 is.
