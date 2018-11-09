From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: set to umask to 0077
Date: Fri, 09 Nov 2018 11:58:44 +0000
Message-ID: <49840.r173380513@nixpkgs.nixlore.dev>
In-Reply-To: <49840@nixpkgs.nixlore.dev>
References: <49840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49840#pullrequestreview-173380513
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you not use the systemd UMask setting here?
