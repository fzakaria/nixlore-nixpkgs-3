From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: copy windows library file to the lib output
Date: Thu, 09 Apr 2020 17:26:51 +0000
Message-ID: <84815.c611651660@nixpkgs.nixlore.dev>
In-Reply-To: <84815@nixpkgs.nixlore.dev>
References: <84815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84815#issuecomment-611651660
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! This is pretty close to https://github.com/NixOS/nixpkgs/pull/83181, although I never waited long enough for my PR to build, so it's good to hear this works.

Moving all .a files might end up moving some things we don't expect. I'm not sure if it's an actual problem though.
