From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Mon, 14 Dec 2026 11:11:15 +0000
Message-ID: <600723.c7696738656@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#issuecomment-7696738656
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, realized that (especially since this is 1.0.0) we should display the correct version in the app.

This replacement method is what upstream uses:
- https://github.com/pelican/panel/blob/aea90cb0aa99d71b39d326395b6409a8a18a1b82/.github/actions/stamp-version/action.yml#L22
- https://github.com/pelican/panel/blob/aea90cb0aa99d71b39d326395b6409a8a18a1b82/config/app.php#L9

I also tested this, and it works. (But took a while to show up in the panel, for some reason.)
