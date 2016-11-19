From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Sat, 19 Nov 2016 18:14:29 +0000
Message-ID: <20531.c261730065@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261730065
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vandenoever Could you please rebase this against master for further testing? There are some changes in master to `kdeWrapper` which I think might help. Also, the wrapper is not set up correctly because all the KDE-related dependencies need to be in `propagatedBuildInputs`. Actually, that's true not only for the wrappers but also if you want to avoid CMake hell.
