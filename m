From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Sun, 07 Jun 2015 12:18:26 +0000
Message-ID: <6272.c109746582@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-109746582
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out https://github.com/NixOS/nix/blob/1.8/corepkgs/derivation.nix for more details on what's going on (`derivationStrict` is a primop that returns a set with an attr `drvPath` corresponding to the derivation path (with associated context) and an attr for each output corresponding to that output's path (with associated context))
