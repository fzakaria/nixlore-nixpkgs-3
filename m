From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: enable pie hardening with musl
Date: Tue, 06 Nov 2018 02:29:09 +0000
Message-ID: <49704.c436109861@nixpkgs.nixlore.dev>
In-Reply-To: <49704@nixpkgs.nixlore.dev>
References: <49704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49704#issuecomment-436109861
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking of just doing this for now as it avoid a mass rebuild. If someone wants to try enabling PIE globally, that would be great. It will just probably be on you to debug any of the new failures.
