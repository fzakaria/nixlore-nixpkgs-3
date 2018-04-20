From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse: how to pass -javaagent
Date: Fri, 20 Apr 2018 21:35:45 +0000
Message-ID: <39015.c383229017@nixpkgs.nixlore.dev>
In-Reply-To: <39015@nixpkgs.nixlore.dev>
References: <39015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39015#issuecomment-383229017
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case home manager doesn't do very much, the eclipse module is a very thin wrapper around the `eclipseWithPlugins` function :-)
