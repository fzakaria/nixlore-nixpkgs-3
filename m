From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Sun, 30 Nov 2014 14:25:31 +0000
Message-ID: <5058.c64986841@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-64986841
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged manually. Simplified the descriptions of the options and added some TODO because `networking-proxy.nix` must go into `networking.nix`. To look at some kind of real proxy example, look at the proxy.nix test. You can start from there to test the proxy env vars.

Hope we didn't break anything. I'm open to revert.

Thanks.
