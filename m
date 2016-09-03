From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: Fix output hash
Date: Sat, 03 Sep 2016 18:16:58 +0000
Message-ID: <18092.c244561888@nixpkgs.nixlore.dev>
In-Reply-To: <18092@nixpkgs.nixlore.dev>
References: <18092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18092#issuecomment-244561888
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regrettably, sandboxing doesn't eliminate all sources of impurities. In any case, the correct fix in this case is to identify and fix whatever is causing the impurity.
