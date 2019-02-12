From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Tue, 12 Feb 2019 07:59:39 +0000
Message-ID: <55580.c462655387@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-462655387
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `unzip` to `$PATH` in any way would effectively put it into build dependencies, there is no way around that.

It should be `nativeBuildInputs`, although maybe cross-builds are not the most pressing problem.

Thanks to @alyssais for the other part of troubleshooting, too!
