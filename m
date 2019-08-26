From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Mon, 26 Aug 2019 20:03:52 +0000
Message-ID: <65026.c525009944@nixpkgs.nixlore.dev>
In-Reply-To: <65026@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#issuecomment-525009944
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair, it will help transitively with dependent packages, but won't mitigate "sibling" packages in the same environment. 

In all honesty, it would be nice if mainline python had a solution to this problem instead of instrumenting nix to implement some nix-specific hacks.
