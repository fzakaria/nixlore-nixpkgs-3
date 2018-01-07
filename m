From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-wrapper: fix rotate script failing to restart the service
Date: Sun, 07 Jan 2018 13:09:34 +0000
Message-ID: <33444.c355821816@nixpkgs.nixlore.dev>
In-Reply-To: <33444@nixpkgs.nixlore.dev>
References: <33444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33444#issuecomment-355821816
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat well, as of right now there is no real alternative as unbound+dns-tls does not validate the source.
