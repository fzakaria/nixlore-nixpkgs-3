From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to prevent a service with startAt from being started on configuration switch
Date: Thu, 19 Jul 2018 19:55:14 +0000
Message-ID: <43821.c406394950@nixpkgs.nixlore.dev>
In-Reply-To: <43821@nixpkgs.nixlore.dev>
References: <43821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43821#issuecomment-406394950
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using a systemd timer unit? Basic example: https://gist.github.com/Infinisil/e8c341eaf81e84df113265247164cc53
