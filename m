From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 17 Jul 2023 10:22:47 +0000
Message-ID: <81460.c1637810780@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1637810780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the missing `mod-*` sections.  That was an oversight, corrected now.  Ordering **here** does not matter.  (Confirmed upstream.  Your docs screenshot is about ordering inside zone template.)

I also added the promised check for rubbish sections and updated their list (years have passed).
