From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Tue, 23 Jul 2019 17:45:01 +0000
Message-ID: <65035.c514313131@nixpkgs.nixlore.dev>
In-Reply-To: <65035@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#issuecomment-514313131
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc, I just need to make one more change. I need to remove Gmsh as a dependency on Darwin as it doesn't seem to build and after than have @smaret retest. I updated the PySparse version since smaret review and checked that it built on Darwin so I'll ping smaret to retest once that is done.
