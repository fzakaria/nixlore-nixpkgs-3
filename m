From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: add upstream kernel system test suite
Date: Thu, 17 Dec 2026 22:46:33 +0000
Message-ID: <603483.c7823615911@nixpkgs.nixlore.dev>
In-Reply-To: <603483@nixpkgs.nixlore.dev>
References: <603483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603483#issuecomment-7823615911
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217224633.CTJWGPEhAigXDlswY_-z8L6BwueIwyd3mG8KTilm4IU@z>

@adamcstephens my thinking was that these suites are primarily to validate the package itself. That they run in a NixOS test is an implementation detail. We do the same for OVN, which is the example I follow here. Not sure what Hydra coverage gives us. But I'm happy to change the direction. Let me know.
