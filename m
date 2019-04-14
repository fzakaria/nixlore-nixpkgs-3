From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Sun, 14 Apr 2019 14:17:09 +0000
Message-ID: <59431.c482985525@nixpkgs.nixlore.dev>
In-Reply-To: <59431@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431#issuecomment-482985525
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see the connection to `WebOb`, but I can see that `WebOb` appears to have `pytest` in its `propagatedBuildInputs`, which seems wrong.
