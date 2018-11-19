From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 00:00:37 +0000
Message-ID: <50527.c439738239@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439738239
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar That is definitely a disadvantage of doing ```make check```. But, I believe ```ninja test``` will pass these correctly. Ideally you should just have to pass them in as ```checkFlags = "...";```.
