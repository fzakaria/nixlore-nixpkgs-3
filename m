From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: fix default version
Date: Sun, 24 Sep 2017 23:12:24 +0000
Message-ID: <29743.r64775731@nixpkgs.nixlore.dev>
In-Reply-To: <29743@nixpkgs.nixlore.dev>
References: <29743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29743#pullrequestreview-64775731
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this locally on the `release-17.09` branch and this does fix the failing tests in #28643, thanks! Also tested with my local configurations and those continue to work (same hashes).

IMO the parameters to `versionAtLeast` should have been flipped to make it more useful for partial application, but it's too late to change that easily now.
