From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Tue, 02 Jan 2018 12:04:14 +0000
Message-ID: <33270.c354753172@nixpkgs.nixlore.dev>
In-Reply-To: <33270@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#issuecomment-354753172
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 3.27.3 means updating glib to >=2.55 (also glibmm,…) which means we will trigger a rather large rebuild.. I am currently doing that locally to see what else might need fixes then.
