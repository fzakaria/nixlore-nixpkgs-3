From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] No Net::Ping test in building perl-5.16.3
Date: Thu, 30 Jan 2014 08:02:21 +0000
Message-ID: <1632.c33667069@nixpkgs.nixlore.dev>
In-Reply-To: <1632@nixpkgs.nixlore.dev>
References: <1632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1632#issuecomment-33667069
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's interesting. I thought it was due to the firewall as the name of the module (Net::Ping) suggested. I was testing this on AFS workspace on my machine which has a very strict firewall and SELinux. I am going to investigate errors further if I can have more information from verbose logs.
