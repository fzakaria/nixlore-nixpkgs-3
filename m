From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optional config for teamviewer
Date: Thu, 30 Oct 2014 17:39:13 +0000
Message-ID: <4730.c61135344@nixpkgs.nixlore.dev>
In-Reply-To: <4730@nixpkgs.nixlore.dev>
References: <4730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4730#issuecomment-61135344
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, I think it's cleaner/better to leave `config` out of the package expression file and have it in `all-packages.nix` instead. Just make the expression take url + sha256 as arguments.
