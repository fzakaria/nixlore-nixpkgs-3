From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Tue, 13 Nov 2018 19:58:22 +0000
Message-ID: <50323.c438414865@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-438414865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `ctest` is probably a better idea, since it works across backends.
