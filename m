From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.rsyslogd: Port to python
Date: Sat, 22 Feb 2020 00:29:39 +0000
Message-ID: <80096.c589892722@nixpkgs.nixlore.dev>
In-Reply-To: <80096@nixpkgs.nixlore.dev>
References: <80096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80096#issuecomment-589892722
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the look of it, `handleTest` seems to have a problem with files returning an attrset of tests. @Infinisil, do you know what's going on here?
