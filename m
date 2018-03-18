From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchGit does not find private git repo
Date: Sun, 18 Mar 2018 23:57:56 +0000
Message-ID: <35383.c374068494@nixpkgs.nixlore.dev>
In-Reply-To: <35383@nixpkgs.nixlore.dev>
References: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383#issuecomment-374068494
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem. Assuming the user as whom you are running the Nix command has an SSH key that works with the private repo on GitHub, try this URL, which works for me:

`ssh://git@github.com/private/private-repo.git`
