From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add option for cgroup accounting
Date: Mon, 12 Mar 2018 05:33:14 +0000
Message-ID: <36772.c372198114@nixpkgs.nixlore.dev>
In-Reply-To: <36772@nixpkgs.nixlore.dev>
References: <36772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36772#issuecomment-372198114
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari i can't think of any reason, but there might be special cases. then one still can disable this option and use `systemd.extraConfig`.
