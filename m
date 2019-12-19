From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set major updates
Date: Thu, 19 Dec 2019 20:52:52 +0000
Message-ID: <76059.c567672105@nixpkgs.nixlore.dev>
In-Reply-To: <76059@nixpkgs.nixlore.dev>
References: <76059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76059#issuecomment-567672105
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a PR to fix imgaug here: https://github.com/NixOS/nixpkgs/pull/67494
gym doesn't need it unless it's bumped
and baselines currently removes it from the install_requires

Although eventually, we should add it. I just don't have the will right now.
