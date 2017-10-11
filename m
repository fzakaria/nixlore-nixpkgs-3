From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql10 and postgis 2.3
Date: Wed, 11 Oct 2017 13:49:44 +0000
Message-ID: <30315.c335815908@nixpkgs.nixlore.dev>
In-Reply-To: <30315@nixpkgs.nixlore.dev>
References: <30315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30315#issuecomment-335815908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is for overriding postgresql dependency without recompilation? It should probably be enough to just update the bottom part. See #22126
