From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea 1.10.3 -> 1.11.0
Date: Fri, 20 Mar 2020 14:47:56 +0000
Message-ID: <80175.c601738616@nixpkgs.nixlore.dev>
In-Reply-To: <80175@nixpkgs.nixlore.dev>
References: <80175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80175#issuecomment-601738616
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it tries to get gitea running as your local user and needs the git config for it.

I just updated gitea locally to 1.11.3 (based on your patch) and while the test and the db migration appear to work fine, the frontend is broken and needs to be built from source by us or we find a tarball with a prebuilt frontend.

Currently investigating which solution is the best :)
