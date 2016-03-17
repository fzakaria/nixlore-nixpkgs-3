From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hydraPlatform to all ocaml modules and ocaml versions.
Date: Thu, 17 Mar 2016 08:04:41 +0000
Message-ID: <13976.c197748939@nixpkgs.nixlore.dev>
In-Reply-To: <13976@nixpkgs.nixlore.dev>
References: <13976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13976#issuecomment-197748939
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need this? The default value (i.e., `hydraPlatforms` defaults to `platforms`) is fine for all OCaml packages that Hydra looks at.
