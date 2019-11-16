From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: fix CVE-2018-20030
Date: Sat, 16 Nov 2019 18:14:28 +0000
Message-ID: <72958.c554661041@nixpkgs.nixlore.dev>
In-Reply-To: <72958@nixpkgs.nixlore.dev>
References: <72958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72958#issuecomment-554661041
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah nice! I looked at the fetchpatch code but for some reason missed the `excludes` part.
