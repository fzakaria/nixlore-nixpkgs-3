From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 09:30:28 +0000
Message-ID: <600487.rc4885800002@nixpkgs.nixlore.dev>
In-Reply-To: <600487.patch.97b801799d25@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.patch.97b801799d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4885800002
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211093028.6OGMGvc2JGSG89L8xEJYkQS1d05rXmHSXR1NnA1V7pg@z>

> diff --git a/nixos/tests/matrix/tuwunel.nix b/nixos/tests/matrix/tuwunel.nix

This should be `host2` (same one line below).  I must've typo'd this when I wrote the test and only now noticed.  Let's fix this since we're actually using the tests here.
