From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 15:43:27 +0000
Message-ID: <5832.c70513992@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70513992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 many thanks for these details, I believe it will take some time to redesign the dependency-graph.

As a simple and painless solution why not to merge the https://github.com/NixOS/nixpkgs/pull/5846  ?  Pretty simple and safe implementation I think.  @lethalman already merged similar to master https://github.com/NixOS/nixpkgs/pull/5845
