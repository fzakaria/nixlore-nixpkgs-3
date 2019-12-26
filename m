From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Thu, 26 Dec 2019 12:25:44 +0000
Message-ID: <76174.c569050024@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-569050024
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin it is because little-z expects glob-pattern, like `${stateDir}/logs/*`. In the end I went with big-Z but without changing mode
