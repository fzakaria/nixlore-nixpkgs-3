From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Thu, 10 Sep 2026 08:06:14 +0000
Message-ID: <553364.c5615260228@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5615260228
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910080614.zwpXam1fHCbNzMbLgRuCvGSEUCPdOfnakCAxBe3zP6o@z>

I fear this work is downstream of the recursion problem solved. In my mind solving that requires some kind of defs like json-schema $defs with references to break the recursion.
