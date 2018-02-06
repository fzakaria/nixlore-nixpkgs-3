From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: switch to parameterized and thereby fix Hydra test
Date: Tue, 06 Feb 2018 11:00:09 +0000
Message-ID: <34643.c363387927@nixpkgs.nixlore.dev>
In-Reply-To: <34643@nixpkgs.nixlore.dev>
References: <34643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34643#issuecomment-363387927
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh see my comment in the other PR, shouldn't we rather drop the `warn` expression for now and try to get rid of all usages or shall we make python builds pass if a warning is rendered?
