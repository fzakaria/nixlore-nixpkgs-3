From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Arpack in Julia
Date: Sun, 16 May 2021 09:38:47 +0000
Message-ID: <70536.c841792732@nixpkgs.nixlore.dev>
In-Reply-To: <70536@nixpkgs.nixlore.dev>
References: <70536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-841792732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LsqFit installs cleanly and with tests passing on v1.0.5, v1.5.4, and v1.6.1. It does not work on v1.0.4, but it is marked as insecure and should be replaced anyway with v1.0.5 which will work. Closing as this most likely was somehow resolved upstream in the Julia package ecosystem. My personal guess is that we have JLLs to thank.
