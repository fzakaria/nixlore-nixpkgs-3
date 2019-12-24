From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk package fails to install: Source 404
Date: Tue, 24 Dec 2019 15:37:01 +0000
Message-ID: <74248.c568768085@nixpkgs.nixlore.dev>
In-Reply-To: <74248@nixpkgs.nixlore.dev>
References: <74248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74248#issuecomment-568768085
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that we are not legally allowed to re-distribute `unfree` packages so we cannot mirror them. And neither can archive.org. Some packages actually be `unfreeRedistributable` but those likely do not allow modification so we cannot cache the expressions either (though caching `src`s might be okay here).
