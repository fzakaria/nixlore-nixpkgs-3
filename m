From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/dotnet: get rid of all uses of `rec`
Date: Wed, 16 Dec 2026 02:44:24 +0000
Message-ID: <602808.c7757295836@nixpkgs.nixlore.dev>
In-Reply-To: <602808@nixpkgs.nixlore.dev>
References: <602808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602808#issuecomment-7757295836
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested by building ilspycmd and rhythia, in both cases nothing but that drv rebuilt, so this causes no changes in the outputs

> only tested on aarch64-linux, I'm hoping that it's the same on x86_64-linux, though please test as well before merging

This doesn't change any packages on either platform, so I think we're okay there.

Is this part of some global effort to phase out `rec`?  I see some recent examples of removing `rec`, but none that resort to using `lib.fix`.
