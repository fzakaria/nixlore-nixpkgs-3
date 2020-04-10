From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Fri, 10 Apr 2020 16:59:40 +0000
Message-ID: <69414.c612121288@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-612121288
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #84608 is an example how to use the nspawn module itself for "containers". You could just configure your networkd inside the container/machine-config.
