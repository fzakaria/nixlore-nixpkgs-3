From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd module notification emails report "lack of SMART capability"
Date: Wed, 25 Mar 2020 19:18:15 +0000
Message-ID: <82744.c604035316@nixpkgs.nixlore.dev>
In-Reply-To: <82744@nixpkgs.nixlore.dev>
References: <82744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82744#issuecomment-604035316
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by upstream (https://github.com/smartmontools/smartmontools/commit/216f749c04325e95f30f67e28f6cf4da902e9382).
The fix will be in smartmontools 7.2.
