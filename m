From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Thu, 18 Apr 2019 18:23:11 +0000
Message-ID: <58606.c484626924@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484626924
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 you're right, seems to be https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/7/default.nix#L21 ~which was introduced in https://github.com/NixOS/nixpkgs/commit/c42118bb822ae35431343109aeb903f2c2d121af~ nevermind it was there when gcc7 started: https://github.com/NixOS/nixpkgs/commit/0dc54737306051cf8649394b96f5e9513616fa8b

EDIT: seems to go as far back as 6 years ago (with gcc 4.8), maybe it could be removed?
