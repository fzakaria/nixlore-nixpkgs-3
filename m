From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Tue, 19 Feb 2019 16:17:45 +0000
Message-ID: <52685.r205302131@nixpkgs.nixlore.dev>
In-Reply-To: <52685@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#pullrequestreview-205302131
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this doesn't work for me (with fixed evaluation), `:Files` still breaks in a vim configured by `vim_configurable` with `fzf-vim` loaded as plugin.
