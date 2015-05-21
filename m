From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Thu, 21 May 2015 05:51:55 +0000
Message-ID: <7890.c104146970@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890#issuecomment-104146970
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, you can use `fetchFromGitHub` if you're changing from `fetchgit` to archives. Release src tarballs never disappear if the rev/tag is still there.
