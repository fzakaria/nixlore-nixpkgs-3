From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildkite service fails to start when secrets aren't globally readable
Date: Thu, 14 Nov 2019 15:17:07 +0000
Message-ID: <64670.c553933170@nixpkgs.nixlore.dev>
In-Reply-To: <64670@nixpkgs.nixlore.dev>
References: <64670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64670#issuecomment-553933170
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it has been superceded by https://github.com/NixOS/nixpkgs/pull/68378 ,which does not use `PermissionsStartOnly=true`
