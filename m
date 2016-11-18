From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Fri, 18 Nov 2016 17:52:17 +0000
Message-ID: <20513.c261596287@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-261596287
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Minimise attack surface
2) Until nodejs can be built with LibreSSL, I'd rather not pretend to be secure
