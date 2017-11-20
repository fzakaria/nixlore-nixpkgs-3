From: "BlessJah" <BlessJah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: Module maven_artifact.py missing dependency
Date: Mon, 20 Nov 2017 20:13:46 +0000
Message-ID: <25869.c345817332@nixpkgs.nixlore.dev>
In-Reply-To: <25869@nixpkgs.nixlore.dev>
References: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869#issuecomment-345817332
X-GitHub-Login: BlessJah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh #28171 can be worked around by providing `python27.withPackages` environment passed as `ansible_python_interpreter`. I've tested that on Linux, I've also checked that script can be used as shebang interpreter on MacOS 10.13. @copumpkin pointed that it may break MacOS 10.11 and prior.
