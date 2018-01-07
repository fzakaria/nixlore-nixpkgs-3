From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: apply upstream patch to fix build w/boost 1.66
Date: Sun, 07 Jan 2018 14:51:15 +0000
Message-ID: <33552.c355827845@nixpkgs.nixlore.dev>
In-Reply-To: <33552@nixpkgs.nixlore.dev>
References: <33552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33552#issuecomment-355827845
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was responding to the issue/build failure, which this fixes. But I'm not sure how to test the resulting derivation "works"-- although since this is a minor change from upstream I expect it works as well as it did previously.
