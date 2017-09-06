From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: fixed-output derivation to avoid rebuilds
Date: Wed, 06 Sep 2017 21:21:03 +0000
Message-ID: <29030.c327615943@nixpkgs.nixlore.dev>
In-Reply-To: <29030@nixpkgs.nixlore.dev>
References: <29030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29030#issuecomment-327615943
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pattern adds a second hash that needs to be updated on version bumps. How much rebuilding is "saved"? Is it worth it?
