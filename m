From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-ui: fix build
Date: Wed, 30 May 2018 21:38:09 +0000
Message-ID: <41268.c393328110@nixpkgs.nixlore.dev>
In-Reply-To: <41268@nixpkgs.nixlore.dev>
References: <41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41268#issuecomment-393328110
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A direct reference stopped on `meta.broken` before going into loop, so I thought there is no need to double-check… Fixed, sorry
