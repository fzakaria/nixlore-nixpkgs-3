From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.pytest-mock bulid fails
Date: Tue, 02 Jul 2019 12:59:45 +0000
Message-ID: <63826.c507665877@nixpkgs.nixlore.dev>
In-Reply-To: <63826@nixpkgs.nixlore.dev>
References: <63826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63826#issuecomment-507665877
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just backport that [one commit](https://github.com/pytest-dev/pytest-mock/pull/151/commits/970e4b1f8cfd6bd750b4c8240efad378cbf049c2) for now instead of bumping the whole package?
