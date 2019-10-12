From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Sat, 12 Oct 2019 07:38:17 +0000
Message-ID: <70573.c541296942@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-541296942
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I commented, not sure why it didn't get posted...

Recommenting now....


So this is obviously a big changeset, and as I see- this has two components:

1) The easy part- version and hash change.

2) The crazy difficult part, which is the clang/clazy part. Since you introduced it, my guess would be that you've already tested it to your satisfaction. So probably good to go.

That said, may I request that you mention some steps as to how to go about making these changes for the future versions. Or perhaps make the clazy version optional?
