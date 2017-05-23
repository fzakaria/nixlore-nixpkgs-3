From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable hydra jobs for some of the darwin only packages
Date: Tue, 23 May 2017 12:42:01 +0000
Message-ID: <25930.c303385388@nixpkgs.nixlore.dev>
In-Reply-To: <25930@nixpkgs.nixlore.dev>
References: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930#issuecomment-303385388
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should change the fallback for no meta in release-lib to include all of supported systems. Then we only need to worry about the case where the meta is explicitly darwin only.
