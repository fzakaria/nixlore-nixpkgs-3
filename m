From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Mon, 12 Sep 2016 11:53:34 +0000
Message-ID: <18503.c246324645@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-246324645
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the generated openssh config file, maybe your directive is being overriden.
