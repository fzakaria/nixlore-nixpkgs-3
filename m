From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 18:10:21 +0000
Message-ID: <607338.c8159670334@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8159670334
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that it's not _open-webui_ that fails, but a dependency: opentelemetry-instrumentation-sqlalchemy-0.64b0.
