From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 03 Apr 2017 13:08:34 +0000
Message-ID: <23518.c291137465@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-291137465
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @layus [...] it seems I need to install chromium into my profile so the desktop file gets propagated correctly.

Yes, it only works if chromium is installed in the profile. Otherwise it cannot find chromium-browser.desktop and fails to set it as the default.
