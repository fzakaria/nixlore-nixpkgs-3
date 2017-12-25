From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Mon, 25 Dec 2017 17:13:46 +0000
Message-ID: <33026.c353880914@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-353880914
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant in general, not in the specific case, for example in #33033 I can't think of a reliable way to detect if the system is a laptop or not.
I agree that the place to generate a configuration according to the underlying system is `nixos-generate-config`, now that I read the source I recognize that it already does hardware recognition. Maybe it's worth looking into a way to integrate it with the knowledge inside `nixos-hardware`.

Without going too off-topic, I have a X200 with libreboot on it, so tp_smapi does not work. Is there a way to detect this condition?
