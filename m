From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: add symlink for sublimetext
Date: Tue, 11 Nov 2014 17:20:12 +0000
Message-ID: <4928.c62581983@nixpkgs.nixlore.dev>
In-Reply-To: <4928@nixpkgs.nixlore.dev>
References: <4928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4928#issuecomment-62581983
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a quick fix at https://github.com/wbond/package_control/pull/775 -- they are indeed not using SSL_CERT_FILE environ variable and instead use hard-coded paths list.
