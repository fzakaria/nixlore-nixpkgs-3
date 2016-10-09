From: "jbarthelmes" <jbarthelmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm service: Install SDDM when enabling it as a display manager
Date: Sun, 09 Oct 2016 22:19:58 +0000
Message-ID: <19404.c252517028@nixpkgs.nixlore.dev>
In-Reply-To: <19404@nixpkgs.nixlore.dev>
References: <19404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19404#issuecomment-252517028
X-GitHub-Login: jbarthelmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand what you were saying now. Something else may be wrong with the service script, because manually adding SDDM to `environment.systemPackages` fixed the issue (empty text mode screen instead of SDDM). Will reopen with a correct fix.
