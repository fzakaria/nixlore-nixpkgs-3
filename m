From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Switch to system users
Date: Sat, 12 Oct 2019 20:32:37 +0000
Message-ID: <71055.c541359271@nixpkgs.nixlore.dev>
In-Reply-To: <71055@nixpkgs.nixlore.dev>
References: <71055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71055#issuecomment-541359271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I planned to do this as part of NixOS/rfcs#52. This should be backwards compatible as I check recently. Currently there is a limit of 100 dynamic system users, but https://github.com/NixOS/nixpkgs/pull/65698 will increase this, so this shouldn't be a problem.
