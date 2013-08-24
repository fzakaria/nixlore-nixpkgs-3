From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add emacs24-nox: emacs built without X (or GTK) libraries.
Date: Sat, 24 Aug 2013 07:44:49 +0000
Message-ID: <830.c23204735@nixpkgs.nixlore.dev>
In-Reply-To: <830@nixpkgs.nixlore.dev>
References: <830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/830#issuecomment-23204735
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this breaks the case "with X, but not gtk", which was available before.
