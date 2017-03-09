From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Thu, 09 Mar 2017 21:31:44 +0000
Message-ID: <22729.c285489883@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-285489883
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @copumpkin I agree that `lsb_release` is a legacy tool but like @copumpkin said tools and humans probably still use it a fair amount. Do you think we should include `lsb_release` by default or not? And if you have time for it I'd be interested what you think of #23175 (it basically extends the `nixos-version` Bash script so that we could use it for `lsb_release` as well).
