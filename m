From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] libssl abstraction, default to libressl instead of openssl
Date: Mon, 19 Oct 2015 14:29:57 +0000
Message-ID: <10468.c149231622@nixpkgs.nixlore.dev>
In-Reply-To: <10468@nixpkgs.nixlore.dev>
References: <10468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10468#issuecomment-149231622
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar up to libressl 2.2\* there should be no problems with discontinued APIs, only 2.3 removes all SSLv3 code which I have seen break 2 packages so far, one fixed on master (#10463), the other open in #10465
