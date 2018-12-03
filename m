From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gateone: needs tornado_4
Date: Mon, 03 Dec 2018 14:50:52 +0000
Message-ID: <51435.c443736221@nixpkgs.nixlore.dev>
In-Reply-To: <51435@nixpkgs.nixlore.dev>
References: <51435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51435#issuecomment-443736221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python modules are not allowed to rely on a different version of a package in order to prevent multiple versions in an environment.

Please elaborate on what change is needed?
The need for some packages to depend on `tornado_4` or `tornado` is unavoidable.
