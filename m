From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ec2: return to passing state
Date: Tue, 28 Jan 2020 02:59:44 +0000
Message-ID: <77570.c579056980@nixpkgs.nixlore.dev>
In-Reply-To: <77570@nixpkgs.nixlore.dev>
References: <77570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77570#issuecomment-579056980
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks a bit scary to me, would have preferred for this to be in two separate PRs... Did you verify the EC2 stuff still works? Also wonder about the images spitted out by hydra...

This PR is only updating tests. The EC2 changes that broke the tests, including the default image type changing, were part of #62042.
