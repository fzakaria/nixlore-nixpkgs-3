From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore, utox, qtox, toxic: Update to the newest Dev version
Date: Fri, 30 Jan 2015 09:38:02 +0000
Message-ID: <6065.c72176141@nixpkgs.nixlore.dev>
In-Reply-To: <6065@nixpkgs.nixlore.dev>
References: <6065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6065#issuecomment-72176141
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tox is a bit complicated due to missing stable releases. It's very likely that this PR will break qtox, toxic and tox-bootstrapd. Could you please check if these packages work with the newer libtoxcore version? Shouldn't be a big deal. Just try to build the packages and check whether you can start it
