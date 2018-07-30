From: "andreabedini" <andreabedini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Mon, 30 Jul 2018 05:29:45 +0000
Message-ID: <43972.c408751086@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-408751086
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andreabedini I think the simplest thing is to add a postPatch hook, where you use substituteInPlace to replace ==1.6.0 by >=1.6.0. Plus, you should make upstream aware of it.

thanks @dotlambda, I will try that
