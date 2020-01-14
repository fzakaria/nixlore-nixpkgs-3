From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.venvShellHook: init
Date: Tue, 14 Jan 2020 08:25:26 +0000
Message-ID: <77644.r342354611@nixpkgs.nixlore.dev>
In-Reply-To: <77644@nixpkgs.nixlore.dev>
References: <77644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77644#pullrequestreview-342354611
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Generally I think it's a good idea, see remarks for minor fixes/typos.

Tried the basic cases and worked fine. Do we think there is any need to provide a similar mechanism for python 2 w. `virtualenv` or should we just stick to python 3?

Reviewed-by: d-goldin <d-goldin@users.noreply.github.com>
