From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 06 Feb 2017 21:57:25 +0000
Message-ID: <17106.c277827132@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-277827132
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this done. Please merge.

I added a new nixos module for the openafs server and changed the generation of config files to be copied at activation time. This is necessary, as the server must be able to write to its config location.
