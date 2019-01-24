From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 24 Jan 2019 06:56:26 +0000
Message-ID: <54530.c457088037@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-457088037
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the cloud remotes are in the `extra_requires` of setup.py. Is there anything special required in the `buildPythonApplication` to make sure the `extra_requires` dependency is in fact installed?
