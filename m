From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Fri, 13 Mar 2020 11:36:38 +0000
Message-ID: <82192.c598679394@nixpkgs.nixlore.dev>
In-Reply-To: <82192@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#issuecomment-598679394
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rissson: now the FAHClient can be started with extra options and defaults to the NixOS Team ID. I think this approach is more reliable than providing the config.xml since the service expects the file to be mutable.
