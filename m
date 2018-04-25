From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Wed, 25 Apr 2018 11:42:42 +0000
Message-ID: <31832.c384257497@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-384257497
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer sorry, should be fixed now. Also I think you need to test `kerberos.mit` and `kerberos.heimdal` rather than just `kerberos`
