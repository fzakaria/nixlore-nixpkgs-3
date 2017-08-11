From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fix image json and image manifest
Date: Fri, 11 Aug 2017 17:23:27 +0000
Message-ID: <27877.c321871046@nixpkgs.nixlore.dev>
In-Reply-To: <27877@nixpkgs.nixlore.dev>
References: <27877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27877#issuecomment-321871046
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed an issue I was having when trying to push my Nix-built images up to Artifactory, something about "empty history when trying to create schema1 manifest" - thank you!
