From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 10:02:26 +0000
Message-ID: <14207.c203860642@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-203860642
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, the error is about networking: `error: unit ‘network.target’ is inactive and there are no pending jobs`
