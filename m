From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python fix 9 broken packages
Date: Fri, 19 Jul 2019 08:13:08 +0000
Message-ID: <65023.c513137604@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023#issuecomment-513137604
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh right, because they would both exist on PYTHONPATH, and wouldn't be deterministic in which one would be loaded first....
