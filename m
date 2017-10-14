From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Sat, 14 Oct 2017 11:24:55 +0000
Message-ID: <30397.c336628693@nixpkgs.nixlore.dev>
In-Reply-To: <30397@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336628693
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be useful to include `source /etc/os-release && echo $VERSION` to the report. Most linux systems are migrating to this new standard: https://www.freedesktop.org/software/systemd/man/os-release.html
