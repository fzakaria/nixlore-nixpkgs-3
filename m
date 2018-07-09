From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on darwin, curl uses system root certs
Date: Mon, 09 Jul 2018 21:59:26 +0000
Message-ID: <42317.c403633876@nixpkgs.nixlore.dev>
In-Reply-To: <42317@nixpkgs.nixlore.dev>
References: <42317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42317#issuecomment-403633876
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! We got some sporadic reports from people with cacert issues and from some debugging I knew the variables where getting ignored, but I didn't realise why.
