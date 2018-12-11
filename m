From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.02.177 -> 2.03.01
Date: Tue, 11 Dec 2018 19:35:16 +0000
Message-ID: <51756.c446332683@nixpkgs.nixlore.dev>
In-Reply-To: <51756@nixpkgs.nixlore.dev>
References: <51756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51756#issuecomment-446332683
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it would be fixed on `oquery` master, it would take some time until I do the next `osquery` bump, unfortunately the diff between the patched cmake (I'm partially responsible for) and master's cmake is way too big now.

Until this is fixed upstream and I do the upgrade for `nixpkgs`, wouldn't it be possible to maintain two versions of the package (as this seems to be a breaking change)?
