From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 18 Dec 2016 21:00:57 +0000
Message-ID: <21268.c267846284@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-267846284
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson yeah almost* every `crossSystem` needs to be triaged into `hostPlatform` or `targetPlatform`. There's a lot of work yet to be done.

*I am (for now) keeping `crossSystem` as the user-facing argument for nixpkgs, and letting the cross stdenv use the `*platform` args accordingly.
