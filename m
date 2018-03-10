From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 10 Mar 2018 22:28:05 +0000
Message-ID: <36711.c372072148@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#issuecomment-372072148
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we have to support mono in stable also for at least 6 months, it would be also reasonable to upgrade the default mono version (a newer version of mono4) to receive upstream security fixes. We don't have the man power to backport patches on our own.
