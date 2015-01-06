From: "stephenjudkins" <stephenjudkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 06 Jan 2015 19:52:43 +0000
Message-ID: <4105.c68922862@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-68922862
X-GitHub-Login: stephenjudkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second that ant should explicitly depend on a JDK.  That's how `apache-maven` expression works, why not `apache-ant`? Seems like we should either change maven to work with this weird setup, or preferably change ant to explicitly depend on a JDK.

Who ends up making these decisions? Should someone just make a pull request?
