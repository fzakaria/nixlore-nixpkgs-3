From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Sat, 31 Mar 2018 12:47:47 +0000
Message-ID: <20776.c377690735@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-377690735
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grepping Nixpkgs for kbuildsycoca5 does not show any place where it is explicitly called. Is it called from Plasma already?

It is supposed to be called from `startkde` (per our modifications for NixOS) but that call seems to have evaporated.
