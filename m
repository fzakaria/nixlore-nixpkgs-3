From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delly: init at 0.8.1
Date: Thu, 10 Oct 2019 13:05:05 +0000
Message-ID: <70871.c540568228@nixpkgs.nixlore.dev>
In-Reply-To: <70871@nixpkgs.nixlore.dev>
References: <70871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70871#issuecomment-540568228
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the nice feedback! I've removed buildPhase, only using prePhase. Also I've cleaned up the installPhase, which seems to work.

Anyone knows why the checkMeta validation doesn't work? It says something about scylla-db. I don't think I have anything related to that.
