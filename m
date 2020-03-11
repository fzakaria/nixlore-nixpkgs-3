From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfido2: change dependency from libressl to openssl
Date: Wed, 11 Mar 2020 00:31:18 +0000
Message-ID: <81613.r372408225@nixpkgs.nixlore.dev>
In-Reply-To: <81613@nixpkgs.nixlore.dev>
References: <81613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81613#pullrequestreview-372408225
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

I've honestly always wondered what was meant by the phrasing of their documentation re:libressl vs openssl, apologies as it seems I went the wrong way :cat2: .  Glad the documentation makes this clearer now, regardless.

Can't test eddsa but since it can't work without moving away from libressl this seems safe as it can hardly regress in that capacity.

I've previously tried both libressl/openssl and both worked for my usage. :+1:.

Reviewed-by: dtzWill <dtzWill@users.noreply.github.com>
