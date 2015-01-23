From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixui: include build files
Date: Fri, 23 Jan 2015 16:17:05 +0000
Message-ID: <5917.c71217851@nixpkgs.nixlore.dev>
In-Reply-To: <5917@nixpkgs.nixlore.dev>
References: <5917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5917#issuecomment-71217851
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it only gives that error when the nix store doesn't contain the import path, which is weird because it's in the store?
