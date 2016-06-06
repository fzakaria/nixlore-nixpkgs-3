From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 11:50:55 +0000
Message-ID: <16021.c223937259@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-223937259
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I didn't know that you could set the option again in logind.conf. (What I meant that you could make the default value for `services.logind.extraConfig` be `KillUserProcesses=no`. Then users would get it by default, but would still be able to override it.)
