From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Fri, 18 Dec 2026 22:48:51 +0000
Message-ID: <603364.c7855555317@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7855555317
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218224851.8lrTJh4wsIfqChrCtaNTVJ44qCQArbzALCtH4iMiBiw@z>

FYI it seems like you need to explicitly set `settings.passkey.enabled = false` in addition to `settings.passwordLogin.enabled = false` if you want to solely rely on OIDC.
