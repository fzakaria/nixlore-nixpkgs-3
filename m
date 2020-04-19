From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Sun, 19 Apr 2020 16:11:16 +0000
Message-ID: <84430.c616172298@nixpkgs.nixlore.dev>
In-Reply-To: <84430@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#issuecomment-616172298
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error has been posted at [stackoverflow](https://stackoverflow.com/a/53234995). Maybe adding the mentioned `QMAKE_CXXFLAGS += "-fno-sized-deallocation"` flag helps :-)
