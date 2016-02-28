From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] override newaliases and mailq with symlinks
Date: Sun, 28 Feb 2016 08:50:00 +0000
Message-ID: <12033.c189822330@nixpkgs.nixlore.dev>
In-Reply-To: <12033@nixpkgs.nixlore.dev>
References: <12033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12033#issuecomment-189822330
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner I think that's because they don't define mailq_path and newaliases_path, in that case mailq and newaliases are simply not created. Looks like they are legacy commands.
