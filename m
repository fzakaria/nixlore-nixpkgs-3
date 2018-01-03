From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: differentiate manpage builds, use recurseintoattrs to build and cache contents
Date: Wed, 03 Jan 2018 18:23:13 +0000
Message-ID: <33377.c355086886@nixpkgs.nixlore.dev>
In-Reply-To: <33377@nixpkgs.nixlore.dev>
References: <33377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33377#issuecomment-355086886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ it was intentional that we don't build all those `llvmPackages` on Hydra.
