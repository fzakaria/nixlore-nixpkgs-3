From: "pradeepchhetri" <pradeepchhetri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.9.3 -> 0.10.2
Date: Sun, 29 Jan 2017 18:37:51 +0000
Message-ID: <22239.c275935480@nixpkgs.nixlore.dev>
In-Reply-To: <22239@nixpkgs.nixlore.dev>
References: <22239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22239#issuecomment-275935480
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried debugging this: `simp_le` is failing with the following stacktrace: https://gist.github.com/pradeepchhetri/266b3d6e6fb471378f5b3c1a1bcd8a93

Looks like it is unable to get the version properly. I will debug this further and update the pull request accordingly. Thanks.
