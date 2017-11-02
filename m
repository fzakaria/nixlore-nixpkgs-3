From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Thu, 02 Nov 2017 20:21:43 +0000
Message-ID: <28873.c341546352@nixpkgs.nixlore.dev>
In-Reply-To: <28873@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#issuecomment-341546352
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Files directly in `$out/libexec` are not in place; for example, after installation on NixOS there will be `/run/current-system/sw/libexec/EULA/en.txt`. Could you replace `$out/libexec` with `$out/opt/hubstaff`?
