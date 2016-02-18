From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyring: 3.3 -> 8.4.1
Date: Thu, 18 Feb 2016 07:10:41 +0000
Message-ID: <13065.c185574042@nixpkgs.nixlore.dev>
In-Reply-To: <13065@nixpkgs.nixlore.dev>
References: <13065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13065#issuecomment-185574042
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `nox-review wip` before actually putting the changes into a commit, then it will check what differences were made, which packages were affected and thus which packages have to be rebuild. 
It's possible that in effect only Python packages of a certain version show up. Generally that's because a dependency is only available for that specific Python version, in your case Python 2.7.
