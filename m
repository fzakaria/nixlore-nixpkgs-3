From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform tests seem super flaky
Date: Tue, 11 Apr 2017 20:58:06 +0000
Message-ID: <24833.c293397792@nixpkgs.nixlore.dev>
In-Reply-To: <24833@nixpkgs.nixlore.dev>
References: <24833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24833#issuecomment-293397792
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, never mind, it might actually be just the DNS test that @zimbatm already disabled that's failing. I saw a bunch of failures related to AWS `GetCallerIdentity` and so on but those are seemingly not failures.
