From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: ghcjs: Build core libraries with nix
Date: Thu, 18 Feb 2016 15:22:58 +0000
Message-ID: <13074.c185771947@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074#issuecomment-185771947
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for such a piece of work. I haven't paid attention to the implementation details, but I wanted to say that I find this very convenient, at least as a way to reduce compile times for `ghcjs-boot` (since it would be picking its dependencies from the nix store if available).
