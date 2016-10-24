From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Mon, 24 Oct 2016 19:37:16 +0000
Message-ID: <19809.c255842907@nixpkgs.nixlore.dev>
In-Reply-To: <19809@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#issuecomment-255842907
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm OK, I have changed the base to master and did some cleanups. Furthermore is vnstatd now run as unprivileged user, this should prevent it from wreak havoc.
