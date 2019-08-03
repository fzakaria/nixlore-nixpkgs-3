From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update jupyter
Date: Sat, 03 Aug 2019 01:54:34 +0000
Message-ID: <65824.c517885153@nixpkgs.nixlore.dev>
In-Reply-To: <65824@nixpkgs.nixlore.dev>
References: <65824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65824#issuecomment-517885153
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to remove the jupyterlab* packages because they depended on jsonschema>=3, which is largely incompatible with the rest of python packages.
