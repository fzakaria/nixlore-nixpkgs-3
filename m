From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: use qt's mkDerivation
Date: Fri, 01 Nov 2019 18:37:34 +0000
Message-ID: <72465.c548903542@nixpkgs.nixlore.dev>
In-Reply-To: <72465@nixpkgs.nixlore.dev>
References: <72465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72465#issuecomment-548903542
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This program is already wrapped, so wrapQtAppsHook will ignore wrapping it. This is because it ignores scripts.

It does seem to work anyway, but wrapping a program twice probably isn't great.  
Fixed, if it looks good I'll make a backport PR.
