From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firestarter: 1.7.3 -> 1.7.4
Date: Thu, 31 Oct 2019 10:51:46 +0000
Message-ID: <72334.c548313433@nixpkgs.nixlore.dev>
In-Reply-To: <72334@nixpkgs.nixlore.dev>
References: <72334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72334#issuecomment-548313433
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astro in a future update, you may add `runHook preInstall` and `runHook postInstall` to you installPhase override
