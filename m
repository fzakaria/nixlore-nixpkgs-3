From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnum4, hello: drop obsolete Cygwin patch
Date: Tue, 22 Dec 2026 01:31:50 +0000
Message-ID: <605777.c7933120291@nixpkgs.nixlore.dev>
In-Reply-To: <605777@nixpkgs.nixlore.dev>
References: <605777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605777#issuecomment-7933120291
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222013150.sG-5t7MKZ0ltJmhe4iKlqAvUw6cbYGVcGDMn9C35fOM@z>

This looks good, but can we drop `memcpy-fix-backport-250512` altogether if it's no longer used in nixpkgs?
