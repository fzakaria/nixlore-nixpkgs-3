From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update SHA256 for hplip plugin
Date: Fri, 15 May 2015 18:08:55 +0000
Message-ID: <7850.c102474476@nixpkgs.nixlore.dev>
In-Reply-To: <7850@nixpkgs.nixlore.dev>
References: <7850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7850#issuecomment-102474476
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They probably changed something post-release, but they can't increment the version number without breaking their own installer. I doubt we'll ever know what changed in the tarball (it's several binary blobs). Anyway, LGTM, and reminds me that I need to bump the version.
