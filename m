From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 16:31:04 +0000
Message-ID: <17460.c237608024@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237608024
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how much worse off you are for running without the namespaces, but if we want them looks like setuid is the only choice.
