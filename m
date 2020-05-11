From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[20.03]_wolfssl:_v4.3.0_=E2=86=92_v4.4.0?=
Date: Mon, 11 May 2020 07:56:52 +0000
Message-ID: <86999.c626537797@nixpkgs.nixlore.dev>
In-Reply-To: <86999@nixpkgs.nixlore.dev>
References: <86999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86999#issuecomment-626537797
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm You're completely right. I had missed that curl had grown an option in nixpkgs to officially support the wolfssl build and was still doing my own local override. I've tested the new nixpkgs option, and yes, I agree, we should probably hold off merging this until curl has been updated.
