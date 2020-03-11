From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.8.0 -> 0.8.1
Date: Wed, 11 Mar 2020 17:33:24 +0000
Message-ID: <82211.c597768166@nixpkgs.nixlore.dev>
In-Reply-To: <82211@nixpkgs.nixlore.dev>
References: <82211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82211#issuecomment-597768166
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that CI failure is darn interesting. No idea how we could pass the flag along. Maybe specifying `--manifest-path xidlehook-daemon/Cargo.toml` could help?
