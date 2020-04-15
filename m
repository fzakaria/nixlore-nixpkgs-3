From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.flannel: port to python, unbreak
Date: Wed, 15 Apr 2020 15:13:13 +0000
Message-ID: <85252.r393873543@nixpkgs.nixlore.dev>
In-Reply-To: <85252@nixpkgs.nixlore.dev>
References: <85252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85252#pullrequestreview-393873543
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Test run clean on my machine. Sounds like vxlan-over-qemu-fabric might be to blame for the flakiness. I image a ton of plausible race-conditions in that stack :)

Reviewed-by: johanot <johanot@users.noreply.github.com>
