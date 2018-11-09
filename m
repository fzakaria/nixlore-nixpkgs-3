From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: 1.2.1 -> 1.3
Date: Fri, 09 Nov 2018 05:15:14 +0000
Message-ID: <49208.c437252697@nixpkgs.nixlore.dev>
In-Reply-To: <49208@nixpkgs.nixlore.dev>
References: <49208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49208#issuecomment-437252697
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure appears to be due to a dependency, I think this is safe to update. Tested and worked fine. Due to it causing mass rebuilds I'm a bit hesitant to push to master, so:

pushed to staging as of d836c6ad5727872d20b53b4519398a7690a02512
