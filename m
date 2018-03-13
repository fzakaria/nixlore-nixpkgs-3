From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 19:44:57 +0000
Message-ID: <36882.c372794180@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372794180
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not matter that we force import. There are no problems with it in an estimated 99.999% of cases. In the 0.001% that would have problems with it, NixOS should be properly tested on such a system anyways to realize it wouldn't work and the options should need to be switched off.

may be worth documenting the 0.001% scenario and what sorts of things they'd need to look out for?
