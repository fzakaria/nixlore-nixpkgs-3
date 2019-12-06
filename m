From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Fri, 06 Dec 2019 08:45:19 +0000
Message-ID: <73741.c562485692@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-562485692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't see an actual *need* to upgrade the package. Are there any security fixes that necessitate an upgrade? As far as I can tell not. Anyone that wants the unstable version can easily import a newer nixpkgs and set `gitea.package` or use a container for it. Then they can choose for themselves whether they can handle the API changes, instead of having those forced upon them, on a *stable* release.
