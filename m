From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrapper activation: Approximate atomicity
Date: Tue, 30 Aug 2016 15:51:29 +0000
Message-ID: <18126.c243486634@nixpkgs.nixlore.dev>
In-Reply-To: <18126@nixpkgs.nixlore.dev>
References: <18126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18126#issuecomment-243486634
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh `${wrapperDir}-new` needs to mkdir-ed first probably
