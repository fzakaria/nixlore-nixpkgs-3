From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: refactor and 1.1.5->2.0.0
Date: Sun, 15 Apr 2018 18:18:52 +0000
Message-ID: <38968.c381426645@nixpkgs.nixlore.dev>
In-Reply-To: <38968@nixpkgs.nixlore.dev>
References: <38968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38968#issuecomment-381426645
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdarnell I believe `nativeBuildInputs` is used to refer to packages that are not required at run-time (compilers and the like), so unless whatever libedit provides is only required during build, I believe it should be added to `buildInputs`.
