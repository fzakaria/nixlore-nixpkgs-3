From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Thu, 10 Oct 2019 12:27:19 +0000
Message-ID: <70905.c540548510@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-540548510
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's just related to the empty version string, but at least we know that this is not a drop-in PR.

Yes, flannel had issues recently with missing CNI versions in the configuration, I added it as a default to the kubelet, let's see if the tests are passing now. :crossed_fingers:
