From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 07:23:16 +0000
Message-ID: <57837.c473797368@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-473797368
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to keep PRs separate, when possible.

Still, this PR is looking pretty good, IMO (thanks for the flag names)

I want to verify, that turning useVaapi=false doesn't result in derivation changes (for 19.03).

Barring any objections, I'll merge this in the evening.
