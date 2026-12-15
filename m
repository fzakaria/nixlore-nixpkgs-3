From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 3.5.1 -> 3.6.1
Date: Tue, 15 Dec 2026 19:13:37 +0000
Message-ID: <601443.c7746744404@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443#issuecomment-7746744404
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking runtime dependencies for paperless_ngx-3.6.0-py3-none-any.whl
>   - turbohtml~=1.16.0 not satisfied by version 1.17.0**

I wonder why `pytestRelaxDeps` is failing on this one case.
