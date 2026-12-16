From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: allow uuid to be null
Date: Wed, 16 Dec 2026 00:08:54 +0000
Message-ID: <602985.r6362535144@nixpkgs.nixlore.dev>
In-Reply-To: <602985@nixpkgs.nixlore.dev>
References: <602985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602985#pullrequestreview-6362535144
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The UUID can be written into a file. The path of the file can then be passed to the runner via the `secrets.server.connections.$name.uuid_url` option.

I don't think this is true.[^1][^2]

[^1]: https://code.forgejo.org/forgejo/runner/src/tag/v13.3.0/internal/pkg/config/config.go#L436-L444
[^2]: https://code.forgejo.org/forgejo/forgejo-actions-feature-requests/issues/121
