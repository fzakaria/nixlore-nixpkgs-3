From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade path from 19.09 to 20.03 broken
Date: Tue, 10 Mar 2020 22:23:53 +0000
Message-ID: <82056.c597350303@nixpkgs.nixlore.dev>
In-Reply-To: <82056@nixpkgs.nixlore.dev>
References: <82056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82056#issuecomment-597350303
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be possible to add a `nextcloud-intermediate` package and somehow warn a user when deploying to a system with an older state-version (or just document it in the release-notes).
