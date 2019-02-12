From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `allowUnfree = true` by default and change name
Date: Tue, 12 Feb 2019 08:47:13 +0000
Message-ID: <55616.c462670599@nixpkgs.nixlore.dev>
In-Reply-To: <55616@nixpkgs.nixlore.dev>
References: <55616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55616#issuecomment-462670599
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that searching for unfree software should work without issue.  
However, I strongly disagree with setting allowUnfree = true by default, because that makes NixOS unsafe to use in commercial installations if users don't pay attention to this option. It would be easy to violate an unfree license by installing unfree software in this scenario.
