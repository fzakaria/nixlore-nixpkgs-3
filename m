From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Wed, 30 Dec 2026 11:14:38 +0000
Message-ID: <445146.c8219053436@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-8219053436
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230111438.Y4HOrDISae4TIsDQF6fjn0-NWxEEdwlf4Xsr2_aEOFw@z>

Well, it seems https://github.com/NixOS/nixpkgs/pull/588148 was merged and it also takes the approach of adding a global environment variable (the one from my patch to systemd from this PR!), just in i18n instead of systemd and console. So now only the two env vars for keymaps remain...
