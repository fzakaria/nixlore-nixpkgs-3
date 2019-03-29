From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 16:28:00 +0000
Message-ID: <58542.c478062739@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478062739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine Because it gets wrapped with a PYTHON_PATH that contains exactly the packages that were declared in the build.
