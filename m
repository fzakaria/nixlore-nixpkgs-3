From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simp_le: 0.6.1 -> 0.8.0
Date: Thu, 22 Mar 2018 13:59:36 +0000
Message-ID: <37493.c375315734@nixpkgs.nixlore.dev>
In-Reply-To: <37493@nixpkgs.nixlore.dev>
References: <37493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37493#issuecomment-375315734
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason seems to be `simp_le: error: unrecognized arguments: --tos_sha256 cc88d8d9517f490191401e7b54e9ffd12a2b9082ec7a1d4cec6101f9f1647e7b`

It doesn't use that argument any more, so the test needs to be adjusted.
