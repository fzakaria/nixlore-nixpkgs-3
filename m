From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: Clarify (`configuration`) comment
Date: Fri, 30 Dec 2016 02:40:38 +0000
Message-ID: <21507.c269724712@nixpkgs.nixlore.dev>
In-Reply-To: <21507@nixpkgs.nixlore.dev>
References: <21507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21507#issuecomment-269724712
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we can change word "(configuration)" to "(configuration.nix)", which isn't strictly correct, but looks a better acompany to "end-user configuration file". Personally, I didn't even consider that there was such an attribute before, so I'm ok with removal.

(Discussing comment wordings is funny, it should be included as manual in the future)
