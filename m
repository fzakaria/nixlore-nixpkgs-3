From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Mon, 17 Feb 2020 06:31:03 +0000
Message-ID: <80269.c586837956@nixpkgs.nixlore.dev>
In-Reply-To: <80269@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#issuecomment-586837956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why I ask is that we could export this as a top level `mps-youtube` command using `buildPythonApplication`, and not mess with package (which is much more fragile as to what environment is calling it)
