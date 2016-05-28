From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: Fix and use python 3.4 instead of 3.5
Date: Sat, 28 May 2016 11:49:07 +0000
Message-ID: <15773.c222304556@nixpkgs.nixlore.dev>
In-Reply-To: <15773@nixpkgs.nixlore.dev>
References: <15773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15773#issuecomment-222304556
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh `google-api-python-client`. This is actually in `1.2`. in #15753 I tried to update this package but ... as you can see in the history of #15753 this gets messy as there are new dependencies and unpackaged dependencies and dependencies which want 2.7 and others wanting 3.5 .... I'm not a python guy after all and this seems to be the simplest way to get beancount building.
