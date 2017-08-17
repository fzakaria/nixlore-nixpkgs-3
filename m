From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename dependency attributes
Date: Thu, 17 Aug 2017 03:40:07 +0000
Message-ID: <28327.c322960764@nixpkgs.nixlore.dev>
In-Reply-To: <28327@nixpkgs.nixlore.dev>
References: <28327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28327#issuecomment-322960764
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't use Target. It's confusing and irrelevant to the most software. Build inputs should be "host", native build inputs -"build".
