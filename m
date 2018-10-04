From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Thu, 04 Oct 2018 08:44:59 +0000
Message-ID: <40190.c426935641@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-426935641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Break up nixpkgs itself, then use a nix expression to create a second tree which builds the OS. Nix is the perfect tool for handling complexity, so it should build nixpkgs itself. That would render the code base modular, using multiple repos.
