From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Mon, 23 Jul 2018 15:44:15 +0000
Message-ID: <43819.c407104060@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-407104060
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `configure` script will fail if `num` cannot be found, even if `zarith` is there. Is it a bug to report upstream?
