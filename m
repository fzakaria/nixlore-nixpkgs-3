From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Fri, 24 Apr 2020 00:42:44 +0000
Message-ID: <85381.c618741022@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381#issuecomment-618741022
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the failure to run the binary is that it isn't wrapped with `wrapQtApp`.
