From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 12 Feb 2016 20:30:07 +0000
Message-ID: <7701.c183477437@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-183477437
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the first thing someone with Darwin knowledge could to is to fix https://github.com/NixOS/nixpkgs/issues/6504 which should be able to go through staging. (For details, commit comments of https://github.com/NixOS/nixpkgs/commit/5df65579ce44a30addf8bc3812b959d198bf4fcd in https://github.com/NixOS/nixpkgs/compare/closure-size...dezgeg:multiout-darwin)
