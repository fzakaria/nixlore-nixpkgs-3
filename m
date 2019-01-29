From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.49.0 -> 0.49.1
Date: Tue, 29 Jan 2019 00:08:42 +0000
Message-ID: <54731.c458353679@nixpkgs.nixlore.dev>
In-Reply-To: <54731@nixpkgs.nixlore.dev>
References: <54731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54731#issuecomment-458353679
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin fails to build xz
x86_64-linux fails to build gcc

It's unlikely a meson update issue and might be worth retrying.

@GrahamcOfBorg build meson
