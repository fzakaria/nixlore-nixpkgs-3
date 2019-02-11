From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua51Packages builds failing on macOS
Date: Mon, 11 Feb 2019 09:43:28 +0000
Message-ID: <55553.c462267067@nixpkgs.nixlore.dev>
In-Reply-To: <55553@nixpkgs.nixlore.dev>
References: <55553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55553#issuecomment-462267067
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto well, we could also use ofborg for testing — mention me if you have any PR with a partial fix that needs macOS testing via ofBorg or merging. For example, dropping `mpack` from the generated set for now might make sense…
