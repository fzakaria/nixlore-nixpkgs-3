From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.21 -> 3.41
Date: Sun, 12 Mar 2017 09:02:15 +0000
Message-ID: <23778.c285931550@nixpkgs.nixlore.dev>
In-Reply-To: <23778@nixpkgs.nixlore.dev>
References: <23778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23778#issuecomment-285931550
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cfitsio` no longer builds on darwin: “ld: symbol(s) not found for architecture i386”. The full error can be read in the travis log.
