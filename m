From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root5: fix build
Date: Mon, 25 Mar 2019 03:57:39 +0000
Message-ID: <58108.c476046865@nixpkgs.nixlore.dev>
In-Reply-To: <58108@nixpkgs.nixlore.dev>
References: <58108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58108#issuecomment-476046865
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Thanks for the bump, I went with 5.34.36 for `root5` because 5.34.38 was never announced and probably it is not as widely adopted.

We have 6.x branch under `root`. It is the one to be used by the most people. I am not aware of any such kind of impurities in 6.x that I fix in this PR. The `root5` is needed for legacy purposes.

*edit:* backported to 19.03: 3ba0f35a0706b62a93885660ccdfd162012a16de a6ee6a53a2333de631bc42a8e4c5488767a4d528
