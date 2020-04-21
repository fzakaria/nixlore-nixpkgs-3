From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Tue, 21 Apr 2020 14:15:34 +0000
Message-ID: <73505.c617208027@nixpkgs.nixlore.dev>
In-Reply-To: <73505@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#issuecomment-617208027
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that systemd >=243.4 has been included in `master`, and thus https://github.com/NixOS/nixpkgs/issues/73504 is fixed, this test no longer needs the workaround for https://github.com/NixOS/nixpkgs/issues/73504, which had previously blocked this PR's approval and submission. I think this PR is ready for submission.
