From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 1.5.5 -> 1.7.2
Date: Sat, 02 Nov 2019 22:47:23 +0000
Message-ID: <72435.c549087966@nixpkgs.nixlore.dev>
In-Reply-To: <72435@nixpkgs.nixlore.dev>
References: <72435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72435#issuecomment-549087966
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Future builds would fail when those repos are deleted

nixpkgs uses golang 1.13 which uses by default proxy.golang.org as module mirror to solve that scenario:
>A module mirror is a special kind of module proxy that caches metadata and source code in its own storage system, allowing the mirror to continue to serve source code that is no longer available from the original locations. This can speed up downloads and protect you from disappearing dependencies.
>https://blog.golang.org/module-mirror-launch
