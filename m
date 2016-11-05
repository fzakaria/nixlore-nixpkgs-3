From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 7
Date: Sat, 05 Nov 2016 02:13:32 +0000
Message-ID: <20078.c258584782@nixpkgs.nixlore.dev>
In-Reply-To: <20078@nixpkgs.nixlore.dev>
References: <20078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20078#issuecomment-258584782
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the nss patch, @shlevy! Regarding tar, it is mishandling  `..` in archives: https://lwn.net/Vulnerabilities/705216/ which @NeQuissimus was trying to patch: https://gist.github.com/NeQuissimus/9a01a2215fffba1ce789ca598486fa46
