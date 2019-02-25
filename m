From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-deps 2019-02-01 is broken
Date: Mon, 25 Feb 2019 23:17:29 +0000
Message-ID: <56389.c467224110@nixpkgs.nixlore.dev>
In-Reply-To: <56389@nixpkgs.nixlore.dev>
References: <56389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56389#issuecomment-467224110
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva @kalbasit can it be because `bazel-deps` is pulling artifacts from the internet and the sandbox prevents it? Is there any way we can disable the sandbox for this particular derivation?
