From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.09 edition
Date: Thu, 03 Oct 2019 16:50:24 +0000
Message-ID: <68361.c538029651@nixpkgs.nixlore.dev>
In-Reply-To: <68361@nixpkgs.nixlore.dev>
References: <68361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-538029651
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't be moving to Go 1.13 as the default release just yet. Although [Go1compat](https://github.com/golang/go/commit/aae0b5b0b26bf4fd26cad0111535d703691a9083) tells us that the software is not going to break, but there are some areas that may get affected. I recommend disabling the flaky test on the affected arch.
