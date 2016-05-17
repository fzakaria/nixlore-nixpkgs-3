From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Tue, 17 May 2016 11:09:02 +0000
Message-ID: <15469.c219687285@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-219687285
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's something hacky to try to detect them (I get only ~800 hits, though): https://gist.github.com/dezgeg/94b7895fb79bbe3c32cc9903956690cc

Run like: `nix-instantiate --eval --strict --json ./find-fetchgits.nix --show-trace`
