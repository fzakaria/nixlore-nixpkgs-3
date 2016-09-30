From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Money-Manager-Ex: 0.9.5.1 -> 1.2.7
Date: Fri, 30 Sep 2016 20:02:59 +0000
Message-ID: <18402.c250838959@nixpkgs.nixlore.dev>
In-Reply-To: <18402@nixpkgs.nixlore.dev>
References: <18402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18402#issuecomment-250838959
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failure can be ignored if it's unrelated.
It probably happens because there are changes to packages unrelated to this pr that have not made it to the binary cache yet. So travis tries to build them. The only thing you could do is wait until they are in the binary cache and then force push to retrigger travis build.
