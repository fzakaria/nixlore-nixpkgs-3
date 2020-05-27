From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Implement hitless reloads
Date: Wed, 27 May 2020 23:32:28 +0000
Message-ID: <89012.c634998254@nixpkgs.nixlore.dev>
In-Reply-To: <89012@nixpkgs.nixlore.dev>
References: <89012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89012#issuecomment-634998254
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my reading of https://www.haproxy.com/blog/hitless-reloads-with-haproxy-howto/, `forking` isn't necessary. Did you try it out without?
