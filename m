From: "stevenzeck" <stevenzeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fixed #42730
Date: Mon, 02 Jul 2018 19:47:13 +0000
Message-ID: <42769.c401913553@nixpkgs.nixlore.dev>
In-Reply-To: <42769@nixpkgs.nixlore.dev>
References: <42769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42769#issuecomment-401913553
X-GitHub-Login: stevenzeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 I ran Travis using an [ugly hack](https://github.com/szeck87/atom-beautify/blob/master/.travis.yml) (curl'ing your changed files right into default.nix and env.nix under the .nix-defexpr directory) and it seems to [work](https://travis-ci.org/szeck87/atom-beautify/jobs/399276494).  `nix-env -I . -i atom atom-beta` still seemed to install from unstable and not from the cloned repo.
