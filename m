From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt wrapper causes closure bloat
Date: Mon, 23 Sep 2019 10:20:15 +0000
Message-ID: <69272.c534040571@nixpkgs.nixlore.dev>
In-Reply-To: <69272@nixpkgs.nixlore.dev>
References: <69272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69272#issuecomment-534040571
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper specifically targets host inputs, so I think this is just a matter of some packages leaking build tools out of `nativeBuildInputs`, and a revert would not be necessary.
