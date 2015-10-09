From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.permitRootLogin = "no" does nothing
Date: Fri, 09 Oct 2015 17:24:13 +0000
Message-ID: <10294.c146938557@nixpkgs.nixlore.dev>
In-Reply-To: <10294@nixpkgs.nixlore.dev>
References: <10294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10294#issuecomment-146938557
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the generated `sshd_config` file not contain the setting you specified?
