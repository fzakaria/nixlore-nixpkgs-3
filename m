From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyopenssl: 0.15.1 -> 16.0.0
Date: Thu, 11 Aug 2016 07:36:06 +0000
Message-ID: <17641.c239092228@nixpkgs.nixlore.dev>
In-Reply-To: <17641@nixpkgs.nixlore.dev>
References: <17641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17641#issuecomment-239092228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- searx depends on pyopenssl==0.15.1, so we either need to keep that one, or test whether we can patch pyopenssl. https://headcounter.org/hydra/build/1225527
- service-identity fails as well. https://headcounter.org/hydra/build/1225537 . We might want to update it https://pypi.org/project/service_identity/
