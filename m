From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lwan: init -> 0.1
Date: Sat, 23 Dec 2017 23:37:27 +0000
Message-ID: <32579.r85431507@nixpkgs.nixlore.dev>
In-Reply-To: <32579@nixpkgs.nixlore.dev>
References: <32579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32579#pullrequestreview-85431507
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have removed the parts about valgrind and lua because even with `luaSupport = true` it could not find either of them. They can be added later if needed.

Reviewed-by: orivej <orivej@users.noreply.github.com>
