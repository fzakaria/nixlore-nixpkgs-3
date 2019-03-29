From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 17:36:28 +0000
Message-ID: <58542.c478086208@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478086208
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That's what I thought that proper overriding is probably a bit tedious for the typical usecase. But in a way this pull request isn't the "correct" fix either because `notebook` is just an optional dependency, not required by JupyterHub except in some cases. I have no idea what would be the correct fix..
