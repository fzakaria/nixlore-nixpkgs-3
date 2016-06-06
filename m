From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 11:13:14 +0000
Message-ID: <16021.c223930628@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-223930628
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decisions and policy aside, why not use `config.services.logind.extraConfig`? That way it's possible to control the option, unlike the PR is now; the option is hardcoded into the config file.
