From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Firefox fix
Date: Wed, 15 Mar 2017 13:10:25 +0000
Message-ID: <23917.c286736243@nixpkgs.nixlore.dev>
In-Reply-To: <23917@nixpkgs.nixlore.dev>
References: <23917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23917#issuecomment-286736243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making FF use embedded ICU also fixes the F12-key crash (without causing larger rebuilds), but not the VM one.  There's probably some additional problem, perhaps unrelated to ICU.
