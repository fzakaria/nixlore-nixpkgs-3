From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: init at 0.2.0
Date: Sat, 07 Sep 2019 19:38:04 +0000
Message-ID: <68279.c529140696@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279#issuecomment-529140696
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After my changes, in addition to using the latest sources from master (for nushell), I failed on compiling surf, as it required `async_await`.
