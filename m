From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.faulthandler: 3.1 -> 3.2 and fix build; python2Packages.pytest-faulthandler: remove
Date: Fri, 27 Mar 2020 04:36:52 +0000
Message-ID: <83466.c604810461@nixpkgs.nixlore.dev>
In-Reply-To: <83466@nixpkgs.nixlore.dev>
References: <83466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83466#issuecomment-604810461
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removing `pytest-faulthandler`, since per upstream it should no longer be used w/ pytest >= 5.0:
https://github.com/pytest-dev/pytest-faulthandler
