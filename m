From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mt-940: fix build
Date: Sun, 11 Mar 2018 13:47:17 +0000
Message-ID: <36784.c372116879@nixpkgs.nixlore.dev>
In-Reply-To: <36784@nixpkgs.nixlore.dev>
References: <36784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36784#issuecomment-372116879
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a common error. Typically it's a matter of setting `LC_ALL=en_US.UTF-8;`
