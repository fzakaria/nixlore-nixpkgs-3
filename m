From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Mon, 22 Dec 2025 11:49:55 +0000
Message-ID: <24215.c3681729615@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-3681729615
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be fixed by [#442167](https://github.com/NixOS/nixpkgs/pull/442167).

Confirmed, cmake uses "/usr/local" as default prefix now as of NixOS 25.11. Thanks!
