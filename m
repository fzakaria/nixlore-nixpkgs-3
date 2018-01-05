From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-wrapper: fix rotate script failing to restart the service
Date: Fri, 05 Jan 2018 09:58:11 +0000
Message-ID: <33444.c355516093@nixpkgs.nixlore.dev>
In-Reply-To: <33444@nixpkgs.nixlore.dev>
References: <33444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33444#issuecomment-355516093
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj you are right, i just checked my logs and it seems the key was rotated correctly but the service was never restarted.
I will try to test the PR.
