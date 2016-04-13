From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoogle: add nixos service
Date: Wed, 13 Apr 2016 01:44:07 +0000
Message-ID: <14640.c209184921@nixpkgs.nixlore.dev>
In-Reply-To: <14640@nixpkgs.nixlore.dev>
References: <14640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14640#issuecomment-209184921
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, running this as root is probably not a good idea. As this service probably doesn't have any state to keep and modify, maybe nobody would be fitting.
