From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a host to the `serverAliases` does not cause a refetch of the let's encrypt certificate.
Date: Mon, 20 Apr 2020 13:13:33 +0000
Message-ID: <85437.c616544307@nixpkgs.nixlore.dev>
In-Reply-To: <85437@nixpkgs.nixlore.dev>
References: <85437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85437#issuecomment-616544307
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the service may be restarted correctly, but the service doesn't actually get a new certificate because previous one is supposedly still valid..
EDIT: the reason I think this is that when I rerun the service myself, no new certificate gets fetched.
