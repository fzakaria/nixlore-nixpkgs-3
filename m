From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomcat: update to upstream master
Date: Sun, 24 Aug 2014 08:39:09 +0000
Message-ID: <3704.c53184141@nixpkgs.nixlore.dev>
In-Reply-To: <3704@nixpkgs.nixlore.dev>
References: <3704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3704#issuecomment-53184141
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sfultong, Hi, this looks good. But I'm always worried when changing default versions of software I don't know/use. Why is version 7 the new default when you've just added version 8?

Maybe the tomcat nixos module should expose an option to select which tomcat derivation to use?
