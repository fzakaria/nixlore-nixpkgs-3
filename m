From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document that systemd.services.<name>.script is the same as systemd.services.<name>.serviceConfig.ExecStart
Date: Sat, 26 Aug 2017 07:07:42 +0000
Message-ID: <28539.c325096417@nixpkgs.nixlore.dev>
In-Reply-To: <28539@nixpkgs.nixlore.dev>
References: <28539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28539#issuecomment-325096417
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm not even sure if `serviceConfig.ExecStart` is 'functionally' the same either, because I'm writing a service, and in there when I use `serviceConfig.ExecStart`, the service fails to run with `Exec format error`. But when I use `script` with the same command it works. I might be wrong about that (lmk if I am), but closing based on that.
