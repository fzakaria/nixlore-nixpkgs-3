From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Sun, 14 Jun 2020 13:30:18 +0000
Message-ID: <15399.c643766941@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-643766941
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As @zimbatm mentioned, setting `CGO_ENABLED=0` seems to be the better solution, at least as long as we don't need to link to any dynamic libraries. Wherever the docs about this would live, they should cover that solution aswell IMHO.

Which docs?
