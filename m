From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texworks: init at 0.6.2
Date: Tue, 19 Sep 2017 07:40:10 +0000
Message-ID: <29545.c330456501@nixpkgs.nixlore.dev>
In-Reply-To: <29545@nixpkgs.nixlore.dev>
References: <29545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29545#issuecomment-330456501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before you merge this, I'd like to know what the policy is regarding the `platforms` meta attribute. The build process on macOS seems to be the same as on Linux, but I have no system to test this on.
Would it still be okay to set `meta.platforms` to `platforms.unix`?
