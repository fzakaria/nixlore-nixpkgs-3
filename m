From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Fri, 29 Mar 2019 16:38:33 +0000
Message-ID: <57837.c478066381@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-478066381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the last option is a great idea, since both actually testing all platforms we would like this to be available for and having users compile their own version don't seem like really good solutions.
Given the problems that not only we but also other distros will face which may lead to them removing the patch anyway I'm not sure if divergence is that big an issue - although it would of course be preferable if many distros could share the best solution (and maybe a list of confirmed working devices).
