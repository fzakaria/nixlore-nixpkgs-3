From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: batched rust cargoSha256 upgrades
Date: Sun, 16 Feb 2020 16:08:23 +0000
Message-ID: <80265.c586723610@nixpkgs.nixlore.dev>
In-Reply-To: <80265@nixpkgs.nixlore.dev>
References: <80265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80265#issuecomment-586723610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

individual is fine by me. It does make the build times a lot shorter

plus, rustc take an ungodly amount of RAM to build stuff. I go from ~2Gb used, to 30Gb+ used when kicking off many rust projects
