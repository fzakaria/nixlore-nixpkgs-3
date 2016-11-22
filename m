From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.elasticsearch.listenAddress does not work with special values like '_eth0_'
Date: Tue, 22 Nov 2016 00:17:09 +0000
Message-ID: <20560.c262109362@nixpkgs.nixlore.dev>
In-Reply-To: <20560@nixpkgs.nixlore.dev>
References: <20560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20560#issuecomment-262109362
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes i agree, we should implement another option for es url, I'm fine even with removing postStart. You can create pull request if you need fix asoap, I will put it on to-do.
