From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: 5.3.2 -> 5.3.3
Date: Thu, 31 Dec 2026 14:55:29 +0000
Message-ID: <609747.c8257346175@nixpkgs.nixlore.dev>
In-Reply-To: <609747@nixpkgs.nixlore.dev>
References: <609747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609747#issuecomment-8257346175
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin probably needs `__darwinAllowLocalNetworking = true;`

> --- FAIL: TestReadFileContent (0.00s)
> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
