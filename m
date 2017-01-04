From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: make timesyncd the new default
Date: Wed, 04 Jan 2017 00:20:38 +0000
Message-ID: <21160.c270263394@nixpkgs.nixlore.dev>
In-Reply-To: <21160@nixpkgs.nixlore.dev>
References: <21160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21160#issuecomment-270263394
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we maybe add an assertion so that you cannot enable all ntp daemons simultaneously? I had both timesyncd and chrony running on a machine because I just disabled the ntp service before.
