From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom-us SSO open empty browser page
Date: Tue, 24 Sep 2019 18:11:23 +0000
Message-ID: <69352.c534681083@nixpkgs.nixlore.dev>
In-Reply-To: <69352@nixpkgs.nixlore.dev>
References: <69352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69352#issuecomment-534681083
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something's up with `xdg-open` in general, especially on Gnome. I can't open Zoom anymore from Chromium, for instance. The embedded browser workaround avoids the URL handler (e.g. xdg-open or gio) entirely and allows SSO to work.
