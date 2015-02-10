From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Tue, 10 Feb 2015 14:35:24 +0000
Message-ID: <6272.c73708578@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-73708578
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, you're right. It happens to work because of the `toString` coercion. `listOf package` would be better.
