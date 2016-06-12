From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sun, 12 Jun 2016 12:49:54 +0000
Message-ID: <14753.c225430637@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-225430637
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. One obvious problem is that some exported variables contain bashisms. Currently building https://github.com/mbakke/nixpkgs/commit/a3cc2baf4d372c1790e997728e586c7b57abfebb, but I think you can include that right away.
