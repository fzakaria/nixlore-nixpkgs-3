From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add 6.x version
Date: Fri, 09 Aug 2019 17:31:40 +0000
Message-ID: <66397.c520001551@nixpkgs.nixlore.dev>
In-Reply-To: <66397@nixpkgs.nixlore.dev>
References: <66397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66397#issuecomment-520001551
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Will make the change when I get a chance next - hopefully today :)

Hmm yeah I think upping the default version would be good, but need to check dependencies?

Re refactoring - maybe, but they're minimally different - newer versions depend on at-spi2-core, and I think some earlier versions are missing it (iirc, maybe I'm wrong though).. Having said that - is there a need to support old versions?
