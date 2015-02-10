From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Tue, 10 Feb 2015 12:19:52 +0000
Message-ID: <6272.c73690502@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-73690502
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just check with `isString` whether the argument is a string?
