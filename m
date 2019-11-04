From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add mesonpep517 as build system
Date: Mon, 04 Nov 2019 16:46:08 +0000
Message-ID: <72784.c549442577@nixpkgs.nixlore.dev>
In-Reply-To: <72784@nixpkgs.nixlore.dev>
References: <72784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72784#issuecomment-549442577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need to patch this to support multiple outputs:

https://gitlab.com/thiblahute/mesonpep517/blob/d3ca51c80a7960b71b2f8852c235d9269cf2e038/mesonpep517/buildapi.py#L44-51
