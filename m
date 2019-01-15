From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Geany: Support for GTK2 and GTK3
Date: Tue, 15 Jan 2019 21:36:05 +0000
Message-ID: <53409.c454560635@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409#issuecomment-454560635
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Good point. And that currently breaks darwin build, IIRC. So then this PR is incomplete because it doesn't implement `wrapGAppsHook`?
