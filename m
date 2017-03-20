From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome_mplayer fails with format string build warning
Date: Mon, 20 Mar 2017 13:56:05 +0000
Message-ID: <24096.c287765976@nixpkgs.nixlore.dev>
In-Reply-To: <24096@nixpkgs.nixlore.dev>
References: <24096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24096#issuecomment-287765976
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm That commit is concerning to me from a security standpoint. Doesn't a format-string warning warrant a patch instead of warning suppression?
