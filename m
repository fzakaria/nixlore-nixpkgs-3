From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Wed, 09 Oct 2019 10:47:18 +0000
Message-ID: <70352.c539947318@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-539947318
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the effect on closure size? It doesn't seem desirable to me to make systemd dependent on X.org (via libxkbdcommon).
