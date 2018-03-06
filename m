From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git credential-osxkeychain does not appear to work [ darwin ]
Date: Tue, 06 Mar 2018 23:33:53 +0000
Message-ID: <36223.c370967849@nixpkgs.nixlore.dev>
In-Reply-To: <36223@nixpkgs.nixlore.dev>
References: <36223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36223#issuecomment-370967849
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we generally try to avoid macOS specific features like that since it usually depends on impure parts of the system like frameworks.
