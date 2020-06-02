From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effitask: init at 1.4.0
Date: Tue, 02 Jun 2020 21:04:09 +0000
Message-ID: <84291.c637805430@nixpkgs.nixlore.dev>
In-Reply-To: <84291@nixpkgs.nixlore.dev>
References: <84291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84291#issuecomment-637805430
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had access to a machine with nixos unstable and was able to reproduce the error. Updated it to work on master.

To run it properly, it has to be installed. in nix shell are assets not found. it also neede configured todo.txt-cli (see readme)
