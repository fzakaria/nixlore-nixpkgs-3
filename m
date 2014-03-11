From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 11 Mar 2014 16:26:01 +0000
Message-ID: <1756.c37316142@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-37316142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly: we need the default variants for users to have names like just `git`, `firefox` etc. The other ones can be like `git-light`, `firefox-without-plugins`. Perhaps it sounds worse, but it's unavoidable, and the previous state was broken (only in less visible places).
