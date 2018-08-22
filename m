From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 22 Aug 2018 19:14:47 +0000
Message-ID: <40826.c415147226@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415147226
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I understand your concerns. Making the packages fixed-output does save space (and, less importantly, a little time on rebuilds ). But the method implemented here also has its advantages as described above in terms of maintainability and transparency, so I don't think we should just go back to the previous solution either. Maybe we can find a "best of" solution for 2018.  Let's take that discussion to #45432 .
