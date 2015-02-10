From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Tue, 10 Feb 2015 14:15:03 +0000
Message-ID: <6272.c73705288@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-73705288
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra systemPackages is of type `listOf path`, so I thought it was for derivations. So `systemPackages` should rather use `listOf package` then?
