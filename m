From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 16.03 gitlab won't start
Date: Wed, 06 Apr 2016 01:16:05 +0000
Message-ID: <14478.c206062934@nixpkgs.nixlore.dev>
In-Reply-To: <14478@nixpkgs.nixlore.dev>
References: <14478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14478#issuecomment-206062934
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ya i looked at diff it used to set  environment.GITLAB_APPLICATION_LOG_PATH = "${cfg.stateDir}/log/application.log
