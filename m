From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 4.1 -> 4.2 (fix the git revision and hash to _really_ pull the latest 4.2)
Date: Wed, 14 Oct 2015 15:24:33 +0000
Message-ID: <10388.c148083564@nixpkgs.nixlore.dev>
In-Reply-To: <10388@nixpkgs.nixlore.dev>
References: <10388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10388#issuecomment-148083564
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<pre>
  CC       vmpool.lo
libtool: link: ( cd ".libs" && rm -f "im-cedilla.la" && ln -s "../im-cedilla.la" "im-cedilla.la" )
libtool: link: ( cd ".libs" && rm -f "im-ipa.la" && ln -s "../im-ipa.la" "im-ipa.la" )
libtool: link: ( cd ".libs" && rm -f "im-am-et.la" && ln -s "../im-am-et.la" "im-am-et.la" )
libtool: link: ( cd ".libs" && rm -f "im-viqr.la" && ln -s "../im-viqr.la" "im-viqr.la" )
libtool: link: ( cd ".libs" && rm -f "im-multipress.la" && ln -s "../im-multipress.la" "im-multipress.la" )
libtool: link: ( cd ".libs" && rm -f "im-ti-er.la" && ln -s "../im-ti-er.la" "im-ti-er.la" )
  CC       vmprivate.lo
libtool: link: ( cd ".libs" && rm -f "im-inuktitut.la" && ln -s "../im-inuktitut.la" "im-inuktitut.la" )
libtool: link: ( cd ".libs" && rm -f "im-ti-et.la" && ln -s "../im-ti-et.la" "im-ti-et.la" )
libtool: link: ( cd ".libs" && rm -f "im-cyrillic-translit.la" && ln -s "../im-cyrillic-translit.la" "im-cyrillic-translit.la" )
vmprivate.c: In function 'vmextend':
vmprivate.c:174:2: warning: dereferencing type-punned pointer will break strict-aliasing rules [-Wstrict-aliasing]
  CLRPFREE(SIZE(NEXT(t)));
  ^
The log length has exceeded the limit of 4 Megabytes (this usually means that test suite is raising the same exception over and over).
The build has been terminated.
</pre>
