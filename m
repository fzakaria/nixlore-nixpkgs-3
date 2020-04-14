From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: build chromiumOzone
Date: Tue, 14 Apr 2020 22:17:17 +0000
Message-ID: <85197.c613708790@nixpkgs.nixlore.dev>
In-Reply-To: <85197@nixpkgs.nixlore.dev>
References: <85197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85197#issuecomment-613708790
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion: #82443

This will unfortunately have to wait for a bit until we've resolved #85253 but we can discuss it in the meantime.

I also thought about this and I'd prefer to call it `chromium-experimental`. Why?:
- It's not officially supported (both upstream and by us as we only have capacity to test one build and maintaining Chromium is already demanding enough - i.e. while we'll try to avoid it the build might be broken at times). This is also the main reason for the name.
- We can use `chromium-experimental` to test other features as well (e.g. before using them in `chromium`).
- Ozone might become the default in 2020 (which would make the attribute obsolete).
