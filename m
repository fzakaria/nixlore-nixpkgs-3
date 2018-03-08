From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Thu, 08 Mar 2018 16:35:56 +0000
Message-ID: <36359.c371543389@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371543389
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since behave is designed to be a standalone executable, I've disabled py27.  This should resolve the build issues that came up. Let me know if there is anything else.
