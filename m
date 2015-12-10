From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll doesn't seem to work
Date: Thu, 10 Dec 2015 01:10:49 +0000
Message-ID: <11564.c163454795@nixpkgs.nixlore.dev>
In-Reply-To: <11564@nixpkgs.nixlore.dev>
References: <11564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11564#issuecomment-163454795
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin agreed, it shouldn't depend on the user's environment

@jgillich do you mean v8 as a standalone executable or the ruby bindings (aka therubyracer) ? I didn't know the former was an option. The latter is not really good in my experience, having two GC in the same process and referencing each-other's objects tend to not go very well.
