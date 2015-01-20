From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update heimdall to 1.4.1
Date: Tue, 20 Jan 2015 05:55:41 +0000
Message-ID: <5860.c70608234@nixpkgs.nixlore.dev>
In-Reply-To: <5860@nixpkgs.nixlore.dev>
References: <5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5860#issuecomment-70608234
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to update the version in the name. Also, while you don't need to make that change, I would like it better if you used fetchFromGitHub(which fetches an archive from a rev) instead of fetchgit which fetches the whole repo. Other than that, confirmed working.
