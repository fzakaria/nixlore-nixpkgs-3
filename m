From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Mon, 17 Feb 2020 03:26:22 +0000
Message-ID: <79713.c586801991@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-586801991
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The segfault with the theme set is likely due to some plugin mismatch.

This part is easy: we haven't actually packaged `kdeFrameworks.qqc2-desktop-style`, as required by `plasma-desktop` and others!
