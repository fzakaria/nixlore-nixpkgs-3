From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-python-gql: init at 0.25.1
Date: Fri, 01 Jan 2027 20:38:20 +0000
Message-ID: <604964.c8290413475@nixpkgs.nixlore.dev>
In-Reply-To: <604964@nixpkgs.nixlore.dev>
References: <604964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604964#issuecomment-8290413475
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101203820.J_Q2Mo_Y311YimtXcxP8alBsZhbvtJ1LxcqwpDkZ1c4@z>

I think @SuperSandro2000 coincidentally created a commit changing how missing dependencies are handled for Music Assistant providers at about the same time you created your PR. Even though I don't think it really has an impact on your work, it might be beneficial to try a rebase and run `update-providers.py` again, if only to see whether Deezer still lands in the newly created `providersWithMissingDependencies` afterwards.

I ran into the missing dependency build error and found this PR after looking around for a potential solution, so I thought I'd mention it. 🙂

Here's the commit I'm talking about: 795cac8de63a4f65307bb031aed1ca735f563b3d
