From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document that systemd.services.<name>.script is the same as systemd.services.<name>.serviceConfig.ExecStart
Date: Sat, 26 Aug 2017 09:05:46 +0000
Message-ID: <28539.c325105588@nixpkgs.nixlore.dev>
In-Reply-To: <28539@nixpkgs.nixlore.dev>
References: <28539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28539#issuecomment-325105588
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks so much @bjornfor, that makes it much clearer. I saw that but I didn't realize `ExecStart` commands have to use absolute paths. So in that case `script` is clearly different to `ExecStart`, and my confusion or curiousity came from my lack of familiarity with systemd rather than nixos making anything confusing or anything. So still nothing here to fix, but again, thanks for clearing things up!
