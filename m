From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Sat, 03 Oct 2015 00:06:30 +0000
Message-ID: <10181.c145186116@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145186116
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another problem i was wondering how to solve for the patches I've been doing, this is only required on 32bit builds, it isn't needed at all on 64bit builds, so that means adding some clutter with if (system == ...) everywhere
