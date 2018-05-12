From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig warning: "/etc/fonts/fonts.conf": blank doesn't take any effect anymore
Date: Sat, 12 May 2018 07:59:20 +0000
Message-ID: <40219.c388538264@nixpkgs.nixlore.dev>
In-Reply-To: <40219@nixpkgs.nixlore.dev>
References: <40219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40219#issuecomment-388538264
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, any fontconfig without our patches would look into `/etc/fonts/fonts.conf` instead (regardless of version).  That would affect packages that bundle it, be it in binary or source form.
