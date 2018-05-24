From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE will not automatically update it's start menu
Date: Thu, 24 May 2018 20:33:19 +0000
Message-ID: <40915.c391850197@nixpkgs.nixlore.dev>
In-Reply-To: <40915@nixpkgs.nixlore.dev>
References: <40915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40915#issuecomment-391850197
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A hook for executing kbuildsycoca5 when upgrading your system would be nice.

That would be nice, but AFAIK `nixos-rebuild` does not have hooks. One workaround for individual users would be to make a shell alias, but that's not something we could realistically deploy for everyone using NixOS.
