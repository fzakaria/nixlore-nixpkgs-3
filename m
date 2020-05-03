From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] enlightenment.efl: 1.23.3 -> 1.24.0; new test module
Date: Sun, 03 May 2020 19:09:42 +0000
Message-ID: <86519.r404647972@nixpkgs.nixlore.dev>
In-Reply-To: <86519@nixpkgs.nixlore.dev>
References: <86519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86519#pullrequestreview-404647972
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `python-modules`, generally you will import the individual python package, instead of pulling them off of the `python.pkgs` attr. Allows for overriding that one package.
