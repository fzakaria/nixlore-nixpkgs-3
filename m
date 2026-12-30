From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 05:12:01 +0000
Message-ID: <595963.c8210752997@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#issuecomment-8210752997
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230051201.OqF9UTy5VnIsJAnOUbSZYP7rnXRRHGu1hh1P-Lia89g@z>

I've addressed all of the review feedback, added Apache httpd and OIDC integration tests, and updated mod_auth_openidc to 2.4.20.6. Both new NixOS tests pass locally. Thanks for the review!
