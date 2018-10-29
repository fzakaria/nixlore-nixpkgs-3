From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:32:03 +0000
Message-ID: <49158.c433892590@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433892590
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All addressed, I think. Opened https://github.com/decentfox/aioh2/pull/18 to fix the non-deterministic test issue upstream, but I think for now we should just skip `checkPhase` for that package.
