From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus: Misc updates
Date: Fri, 04 Mar 2016 23:09:26 +0000
Message-ID: <13578.c192514485@nixpkgs.nixlore.dev>
In-Reply-To: <13578@nixpkgs.nixlore.dev>
References: <13578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13578#issuecomment-192514485
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me. Aaand... done.

I also disabled all the dependencies for prometheus and alertmanager, because... well, they don't use them if everything is vendored.
