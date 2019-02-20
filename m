From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Wed, 20 Feb 2019 21:29:06 +0000
Message-ID: <56099.c465761641@nixpkgs.nixlore.dev>
In-Reply-To: <56099@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#issuecomment-465761641
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because you override the installPhase without `runHook postInstall`.
Move what I suggested from postInstall to installPhase, then. My bad.
