From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua interpreters: refactor
Date: Tue, 10 Nov 2015 14:58:15 +0000
Message-ID: <10901.c155442160@nixpkgs.nixlore.dev>
In-Reply-To: <10901@nixpkgs.nixlore.dev>
References: <10901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10901#issuecomment-155442160
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to have those files in separate folders, you should be able to apply setup-hook to all of them from a single source (file)
