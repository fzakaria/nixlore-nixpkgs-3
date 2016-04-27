From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Wed, 27 Apr 2016 21:25:38 +0000
Message-ID: <14234.c215234358@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215234358
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see that Gentoo has Qt split into multiple packages. Maybe we can do this, too, and build only QtWebKit without exceptions? Then we would have QtXmlPatterns, a localized fix and also general niceness from a splitted package. However, I'm unsure -- this may be just too much work to do...
