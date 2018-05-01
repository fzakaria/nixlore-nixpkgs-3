From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Tue, 01 May 2018 13:54:35 +0000
Message-ID: <37703.c385675995@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-385675995
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c  I can't get Writer over 1% no matter what, in Calc I can go as "high" as 5% by dragging a semi-difficult formula to the thousands, but it sits at 1% at idle as well, so nothing I would even remotely call a bug. 

I also think the wrapper should be reverted as soon as possible because without installing libreoffice.libreoffice this package is unusable and it's difficult to find this issue with keywords like "no theme libreoffice" to solve the problem.
