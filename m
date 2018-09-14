From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Fri, 14 Sep 2018 11:00:06 +0000
Message-ID: <45635.c421322296@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-421322296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux we've migrated to build-time linking just with the stub libraries provided by glvnd instead of mesa. (And the stubs are supposed to find the right real libraries during runtime).
