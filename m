From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: fix install to work with browser extensions
Date: Sun, 11 Dec 2016 21:42:10 +0000
Message-ID: <21082.c266310226@nixpkgs.nixlore.dev>
In-Reply-To: <21082@nixpkgs.nixlore.dev>
References: <21082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21082#issuecomment-266310226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is only about redirecting executable, you can also use libredirect instead of namespaces which wraps around execve with LD_PRELOAD.
