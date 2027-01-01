From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: remove duplicate patch
Date: Fri, 01 Jan 2027 13:35:13 +0000
Message-ID: <610048.c8282161489@nixpkgs.nixlore.dev>
In-Reply-To: <610048@nixpkgs.nixlore.dev>
References: <610048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610048#issuecomment-8282161489
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then at least use `fetchpatch` with `revert = true`. But both seem way more involved than this and will break when the patch is removed from the ffmpeg derivation.
