From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Duo Security module and uid/gid support for /etc files
Date: Tue, 18 Feb 2014 12:55:46 +0000
Message-ID: <1775.c35381275@nixpkgs.nixlore.dev>
In-Reply-To: <1775@nixpkgs.nixlore.dev>
References: <1775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1775#issuecomment-35381275
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed all your comments @edolstra - except one - when I tried to use `<para>` as you suggested in 21f60a4, I got this error:
```
manual.xml:2796: element para: Relax-NG validity error : Did not expect element para there
manual.xml:2796: element para: Relax-NG validity error : Expecting element example, got para
manual.xml:2796: element para: Relax-NG validity error : Expecting element bridgehead, got para
manual.xml:2796: element para: Relax-NG validity error : Element para has extra content: para
manual.xml:2796: element para: Relax-NG validity error : Expecting element annotation, got para
```
I went ahead and removed that and fixed up the docs more in b4ab8fe. Looking at my copy of the manual, the result is fine, so it doesn't really need paragraphs.
