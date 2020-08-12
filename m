From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Wed, 12 Aug 2020 05:23:28 +0000
Message-ID: <62353.c672584214@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-672584214
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh... it doesn't apply for openssh 7.9p1:
> 
> https://github.com/macports/macports-ports/blob/master/net/openssh/Portfile#L144

In case anyone else is confused by that, here's the link to the commit that was `master` at the time that comment was posted, this TODO has been addressed now.
https://github.com/macports/macports-ports/blob/fb2b01164dc3784d68d6442687752eea6df1caa7/net/openssh/Portfile#L144
