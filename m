From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test driver py copy from vm
Date: Mon, 25 Nov 2019 06:29:06 +0000
Message-ID: <74077.c558011054@nixpkgs.nixlore.dev>
In-Reply-To: <74077@nixpkgs.nixlore.dev>
References: <74077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74077#issuecomment-558011054
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `make_command` function to auto-quote a lot of arguments before passing to VM; not sure if looking for or implementing advanced type-based approach is worth it (with type `Literal` which is not quoted and the result of quoting being `Literal`)
