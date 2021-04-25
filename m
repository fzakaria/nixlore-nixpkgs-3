From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 25 Apr 2021 22:06:00 +0000
Message-ID: <85039.c826397366@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-826397366
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm considering moving the tests to a separate draft PR,
maybe adding a testing option to the module to get the error injection stuff available in nixos

and adding an option to add extra kernel modules, with `i7core_edac` as an example

and undrafting this PR
