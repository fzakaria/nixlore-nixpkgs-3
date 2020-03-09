From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Mon, 09 Mar 2020 18:50:34 +0000
Message-ID: <80447.c596718409@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#issuecomment-596718409
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the declarativity can be helped with naming? Like using `create_time_lc_collate` instead of `lc_collate` or something similar that signifies that it only affects new databases.
