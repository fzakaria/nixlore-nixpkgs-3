From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 apps have no widget themes
Date: Sun, 06 Mar 2016 10:28:36 +0000
Message-ID: <5053.c192867131@nixpkgs.nixlore.dev>
In-Reply-To: <5053@nixpkgs.nixlore.dev>
References: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-192867131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. Xfce and e19 set `$GTK_DATA_PREFIX` to the system-env path, so that would e.g. prevent me experiencing the problem.
