From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service: error: executing 'git': No such file or directory
Date: Wed, 30 Jan 2019 20:47:27 +0000
Message-ID: <54946.c459102675@nixpkgs.nixlore.dev>
In-Reply-To: <54946@nixpkgs.nixlore.dev>
References: <54946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54946#issuecomment-459102675
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Good one, this seems to work.

Wouldn't it be better to export those packages in the service itself though? The fact that it works via command line and doesn't work via service file is confusing.
