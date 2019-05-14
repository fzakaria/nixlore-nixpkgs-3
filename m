From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 14 May 2019 17:27:59 +0000
Message-ID: <56265.c492332552@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-492332552
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we use systemd.services.*.serviceConfig.StateDirectory?
