From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package Jade on melp-stable-generated is broken
Date: Tue, 13 Sep 2016 18:38:39 +0000
Message-ID: <18550.c246780176@nixpkgs.nixlore.dev>
In-Reply-To: <18550@nixpkgs.nixlore.dev>
References: <18550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18550#issuecomment-246780176
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed now in master. We don't have the ability right now to filter packages based on Emacs version, so there is an Emacs 24 version listed which I presume doesn't work. However, the Emacs 25 version should be present and working.
