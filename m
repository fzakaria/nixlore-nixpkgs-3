From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Mon, 08 May 2017 11:33:22 +0000
Message-ID: <21906.c299843213@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-299843213
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> historically, it's been quite hard to get large scale sweeping changes merged

This is solved with breaking the one monolithic PR into manageable pieces.

> i personally think that the gain here is quite minor. We could add documentation about a "preferred" style though, to make adding new packages easier.

This 'field' has been solved through linters, e.g. gofmt, or several standards in js (due to the scale and scope of the .nix language, I think there will be just one for a long time). I have been able to figure out the "preferred" style through reading how the core packages are written, or packages that have been heavily patched, or via statistics like in https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-273600790.
More than 'adding new packages easier', the process is to be leveraged to machines.
