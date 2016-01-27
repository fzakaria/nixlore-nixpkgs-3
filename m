From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 pkg-config requires x11.
Date: Wed, 27 Jan 2016 06:17:38 +0000
Message-ID: <12585.c175424053@nixpkgs.nixlore.dev>
In-Reply-To: <12585@nixpkgs.nixlore.dev>
References: <12585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12585#issuecomment-175424053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You (typically) don't need both in the same folder (and if so, there's `buildEnv` for that). It's typically sufficient to add both into build inputs.
