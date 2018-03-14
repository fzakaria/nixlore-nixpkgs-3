From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed nodePackage has a dependency issue
Date: Wed, 14 Mar 2018 13:01:55 +0000
Message-ID: <36981.c373012503@nixpkgs.nixlore.dev>
In-Reply-To: <36981@nixpkgs.nixlore.dev>
References: <36981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36981#issuecomment-373012503
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that the nodePacakges installer does something referred to as dependency pinpointing. This could be misbehaving.

https://github.com/NixOS/nixpkgs/blob/fabbf35d8dcc31fd1f5d9f4ff55fcf48d3746f9e/pkgs/development/node-packages/node-env.nix#L344-L346

I haven't yet found the value of `$pinpointDependenciesScriptPath`.
