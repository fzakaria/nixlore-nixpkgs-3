From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.mediaplayer: init at 3.5
Date: Sat, 30 Dec 2017 02:16:30 +0000
Message-ID: <33180.c354522123@nixpkgs.nixlore.dev>
In-Reply-To: <33180@nixpkgs.nixlore.dev>
References: <33180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33180#issuecomment-354522123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you also add `rm build` to `postPatch`, you can get rid of the manual ninja and meson invocations.
