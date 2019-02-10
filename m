From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme
Date: Sun, 10 Feb 2019 11:28:22 +0000
Message-ID: <40874.c462124403@nixpkgs.nixlore.dev>
In-Reply-To: <40874@nixpkgs.nixlore.dev>
References: <40874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40874#issuecomment-462124403
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse the new `nixcloud.TLS` implementation does not use `security.acme` anymore so it is save to close this now. see https://github.com/nixcloud/nixcloud-webservices/blob/master/documentation/nixcloud.TLS.md

we are also using `lego` instead of `simp_le`. 

thanks for bringing that up
