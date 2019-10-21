From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Mon, 21 Oct 2019 14:08:00 +0000
Message-ID: <71529.c544531447@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#issuecomment-544531447
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `elf2sgxs` tool requires a nightly rustc version, for which I added the mozilla overlay. I think this is what's causing the CI failure. Any ideas on what to do with this?
