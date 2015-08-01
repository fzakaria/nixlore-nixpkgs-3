From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Sat, 01 Aug 2015 13:25:36 +0000
Message-ID: <9020.c126915367@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126915367
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, I had hoped to avoid worrying about unpacking bundles but I guess it was inevitable :-) In any case, I've added a commit now that should enable unpacking for those plugin JARs that indicate (through their manifest file) that they want to be unpacked. Please give it a try with gnuarm, I did a basic try myself and I was at least able to create a project using the wizard.

I think installing through Eclipse itself would be nice but I'm a little worried that it would make the installation have a runtime dependency on the Eclipse that was used to install it. This might be an unfounded worry, though, and even if true probably wouldn't be a big problem.
