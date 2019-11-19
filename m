From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: unify virtual console options
Date: Tue, 19 Nov 2019 17:18:21 +0000
Message-ID: <71473.c555613087@nixpkgs.nixlore.dev>
In-Reply-To: <71473@nixpkgs.nixlore.dev>
References: <71473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71473#issuecomment-555613087
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review, @pstch.

> as this PR changes important options that are defined in many configurations, it may be better to isolate it from the changes to the color palette application

I thought about it but I made these changes simultaneously so it would require some nontrivial history rewriting.
