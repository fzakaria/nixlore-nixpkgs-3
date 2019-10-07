From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: Configurable download directory permissions
Date: Mon, 07 Oct 2019 11:14:24 +0000
Message-ID: <70542.c538957751@nixpkgs.nixlore.dev>
In-Reply-To: <70542@nixpkgs.nixlore.dev>
References: <70542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70542#issuecomment-538957751
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points. Indeed, 700 should be enough. I also agree that making the permissions for download-dir and incomplete-dir configurable would be better.

I'll have another go at this and update the PR later.
