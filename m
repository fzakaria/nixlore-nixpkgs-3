From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Wed, 10 Oct 2018 14:28:39 +0000
Message-ID: <46229.c428594227@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-428594227
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: what's the policy or best practice here, regarding Darwin breakage? I feel bad introducing build breakage but on the other hand it doesn't make sense to stall indefinitely -- but it's unclear right now if that's what's happening :).

Hmm well first step is to at least ping the right folks, thought I did this originally whoops! cc @NixOS/darwin-maintainers .
