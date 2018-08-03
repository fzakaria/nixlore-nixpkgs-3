From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Fri, 03 Aug 2018 12:29:21 +0000
Message-ID: <44392.c410238655@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410238655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `systemd.tmpfiles.rules` for more declarative approach?
