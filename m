From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update sha256 in python-hypothesis
Date: Thu, 09 Jan 2020 15:39:44 +0000
Message-ID: <77372.c572617171@nixpkgs.nixlore.dev>
In-Reply-To: <77372@nixpkgs.nixlore.dev>
References: <77372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77372#issuecomment-572617171
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however, this is a dependency of pytest, which is used by the majority of packages. Do you mind targeting the staging branch, as this causes a rebuild of most of the python packages.
