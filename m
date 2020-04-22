From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add docs about nested containers
Date: Wed, 22 Apr 2020 16:47:49 +0000
Message-ID: <85746.c617897950@nixpkgs.nixlore.dev>
In-Reply-To: <85746@nixpkgs.nixlore.dev>
References: <85746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85746#issuecomment-617897950
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This default is readily apparent from the source (`default = !config.boot.isContainer`) but not from the generated documentation (which simply lists `Default: true`).

Why not just set defaultText?

Also, I'm like 80% sure this broke the `nixos-manual-combined` build.
