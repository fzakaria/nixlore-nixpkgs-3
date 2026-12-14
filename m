From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firewalld: Fix zones not allowing for target=default
Date: Mon, 14 Dec 2026 12:22:49 +0000
Message-ID: <600389.c7698727889@nixpkgs.nixlore.dev>
In-Reply-To: <600389@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389#issuecomment-7698727889
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214122249.aMBoCCSFp-ajJiYBW8FFTbiS9prTvV0-yOncZlX7i3c@z>

This actually changes the default behavior so maybe we should guard this with stateVersion?
