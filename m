From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg_1: disable tests
Date: Fri, 26 Jul 2019 19:16:25 +0000
Message-ID: <65428.c515568972@nixpkgs.nixlore.dev>
In-Reply-To: <65428@nixpkgs.nixlore.dev>
References: <65428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65428#issuecomment-515568972
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well caught @petabyteboy - WFM, non-nixos x86_64.

Looking back at the original PR, I added this because the list of reverse dependencies for `openjpeg` was so huge as to make `nox-review` impractical to run. Which is why I didn't check it. Irony of ironies.
