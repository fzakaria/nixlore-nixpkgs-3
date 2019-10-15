From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Tue, 15 Oct 2019 09:46:02 +0000
Message-ID: <71124.c542131247@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-542131247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the state directory was somehow poisoned on the upgrade path from 12.1.x to 12.3.x, when creating a fresh state the backups work just fine.
