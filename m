From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use https for default Hackage homepage
Date: Mon, 28 May 2018 22:10:54 +0000
Message-ID: <41185.c392610389@nixpkgs.nixlore.dev>
In-Reply-To: <41185@nixpkgs.nixlore.dev>
References: <41185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41185#issuecomment-392610389
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I suppose you are right. Personally, I don't buy into TLS because the certificates people use to authenticate their connections tend to be unauthenticated (a.k.a. worthless security-wise), so pretending there'd be a secure connection when there really isn't feels counter-productive to me. That's just me, though. It probably won't hurt to use the `https` URL.
