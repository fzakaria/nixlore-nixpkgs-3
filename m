From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.capstone: 3.0.4 -> 3.0.5
Date: Tue, 16 Jul 2019 22:57:22 +0000
Message-ID: <64930.c512033431@nixpkgs.nixlore.dev>
In-Reply-To: <64930@nixpkgs.nixlore.dev>
References: <64930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64930#issuecomment-512033431
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue in `ropper`'s chain of dependencies.
Indeed, `ropper` relies on `filebytes`, that [has been updated](https://github.com/sashs/filebytes/commit/e5e1959c482ad3dc273d8fab4e728d28161a7803) to remove its dependency to `pathlib`...

Working on a patch to bump its nixpkgs version to `0.9.21` .
