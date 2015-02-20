From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubyLibs are now broken
Date: Fri, 20 Feb 2015 18:58:58 +0000
Message-ID: <6340.c75298277@nixpkgs.nixlore.dev>
In-Reply-To: <6340@nixpkgs.nixlore.dev>
References: <6340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6340#issuecomment-75298277
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where does rubyLibs live? I can't find the string anywhere in nixpkgs.

@joelteon and I phased out rubyLibs in favor of having Ruby apps use the specific versions they require per their Gemfile.

I can bring it back though, if other people have infrastructure using rubyLibs. Unless someone makes a compelling argument, I would treat that as a deprecated feature, though.
