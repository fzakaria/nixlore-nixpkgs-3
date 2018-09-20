From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: support impure dates
Date: Thu, 20 Sep 2018 20:43:30 +0000
Message-ID: <47005.c423326574@nixpkgs.nixlore.dev>
In-Reply-To: <47005@nixpkgs.nixlore.dev>
References: <47005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47005#issuecomment-423326574
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what if the docs said:

> You can break binary reproducibility but have a sorted, meaningful CREATED column by setting <literal>created</literal> to <literal>now</literal>.

*edit: changed and to but*
