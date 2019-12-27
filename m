From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Fri, 27 Dec 2019 13:12:36 +0000
Message-ID: <76437.c569266881@nixpkgs.nixlore.dev>
In-Reply-To: <76437@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#issuecomment-569266881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @primeos: we should not support wrapper options explicitly that are not recommended and/or supported by upstream. On the other hand, I think that providing a `extraOptions` is a better approach and will give the same result for end-users.
