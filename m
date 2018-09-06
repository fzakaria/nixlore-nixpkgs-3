From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 06 Sep 2018 20:47:16 +0000
Message-ID: <38991.c419235882@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419235882
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there no plan to fix this in nixpkgs? The nixos pain seems temporary
while people upgrade, but many people will be running nixpkgs on an OS with
a different libc for a long time to come. Other OSes have their own, often
slower, upgrade path, and the beauty of nix is that it's supposed to allow
that kind of thing :(

On Thu., 6 Sep. 2018, 11:12 pm Vladimír Čunát, <notifications@github.com>
wrote:

> Space for improvement I can see:
>
>    - documentation: entry in release notes, section "backward
>    incompatibilities"
>    - nixos option to provide locale archives for both versions
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419087642>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAA3XCObb_AT3CbZ2v7GjkoPkg-7njo1ks5uYR8ugaJpZM4TWNpP>
> .
>
