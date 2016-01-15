From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapFirefox renames
Date: Fri, 15 Jan 2016 13:51:54 +0000
Message-ID: <12299.c171966282@nixpkgs.nixlore.dev>
In-Reply-To: <12299@nixpkgs.nixlore.dev>
References: <12299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12299#issuecomment-171966282
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new name is much more _discoverable_. Before, if a new user wanted Firefox, they actually needed `firefox-with-plugins` in almost every case and it wasn't clear to them why. Now, if they want Firefox, the just need `firefox`, no explanation needed. Only an experienced Nixpkgs user would want the un-wrapped Firefox, but we may they will know how to find it in either case.
