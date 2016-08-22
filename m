From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-calculator doesn't build due to glib 2.48.2 bugfix bump
Date: Mon, 22 Aug 2016 21:24:33 +0000
Message-ID: <17912.c241555435@nixpkgs.nixlore.dev>
In-Reply-To: <17912@nixpkgs.nixlore.dev>
References: <17912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17912#issuecomment-241555435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Patching glib to remove that single upstream commit fixes the build.
