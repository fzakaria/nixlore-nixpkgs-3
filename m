From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuneiform broken on aarch64-linux due to incomplete RUNPATH
Date: Mon, 28 Jan 2019 18:35:18 +0000
Message-ID: <54793.c458249013@nixpkgs.nixlore.dev>
In-Reply-To: <54793@nixpkgs.nixlore.dev>
References: <54793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54793#issuecomment-458249013
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably something weird with the CMake. This looks suspicious:

https://bazaar.launchpad.net/~jpakkane/cuneiform-linux/trunk/view/head:/install_files.cmake#L6
