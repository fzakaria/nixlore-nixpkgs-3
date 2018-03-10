From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 10 Mar 2018 07:38:44 +0000
Message-ID: <34034.c372010449@nixpkgs.nixlore.dev>
In-Reply-To: <34034@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#issuecomment-372010449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple workaround to avoid future incompatibility would be to detect if the project uses git dependencies and asks the user to provide the cargo-vendor output instead.
The same cargo-vendor output should be also provided in the error message.
Then we don't break existing checksums also, we currently have.
