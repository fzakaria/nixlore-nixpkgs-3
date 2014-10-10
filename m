From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fail if patch in "patches" does not exist
Date: Fri, 10 Oct 2014 08:51:58 +0000
Message-ID: <4445.c58629022@nixpkgs.nixlore.dev>
In-Reply-To: <4445@nixpkgs.nixlore.dev>
References: <4445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4445#issuecomment-58629022
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative would be to set the `pipefail` bash option. Arguably that would be better, since it would also handle the case where the patch exists but cannot be decompressed.
