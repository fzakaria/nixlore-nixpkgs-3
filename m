From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.53 -> 0.11.86
Date: Tue, 05 Mar 2019 09:47:31 +0000
Message-ID: <56838.c469613131@nixpkgs.nixlore.dev>
In-Reply-To: <56838@nixpkgs.nixlore.dev>
References: <56838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56838#issuecomment-469613131
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures on darwin and aarch64 seem to be about insufficient resources building `go` itself, unrelated to this PR.
