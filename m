From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.3.0 -> 1.4.0
Date: Mon, 12 Aug 2019 16:28:55 +0000
Message-ID: <66498.c520497133@nixpkgs.nixlore.dev>
In-Reply-To: <66498@nixpkgs.nixlore.dev>
References: <66498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66498#issuecomment-520497133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut going from the pre-packaged tar to source required an autoreconfHook, and looks like they added openssl as a dependency
