From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessible documentation
Date: Fri, 08 Apr 2016 13:57:55 +0000
Message-ID: <11499.c207442460@nixpkgs.nixlore.dev>
In-Reply-To: <11499@nixpkgs.nixlore.dev>
References: <11499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11499#issuecomment-207442460
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, further source reading suggests that this will still not work, specifically for texinfo, because the basic `nix-env` builder will filter out whatever `dir` file the `postBuild` hook creates. Sad face.
