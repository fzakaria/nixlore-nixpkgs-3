From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add macOS support for KeePassXC package
Date: Wed, 20 Dec 2017 09:11:43 +0000
Message-ID: <32879.c353007065@nixpkgs.nixlore.dev>
In-Reply-To: <32879@nixpkgs.nixlore.dev>
References: <32879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32879#issuecomment-353007065
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also added macdeployqt to qttools on darwin in fb349c84e2ccdbf45ef3430392927586b76f4ed9 (on `staging` branch) because it was confusing not to have it, even though with Nixpkgs keepassxc is better without it (because it copies all dependent libraries into the application directory). (It would be nice to upstream an option to disable the use of macdeployqt in keepassxc.)
