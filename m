From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Fri, 18 Nov 2016 17:01:08 +0000
Message-ID: <20513.c261583888@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-261583888
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually don't see much use in having an option to disable openssl. So cjdns does not _need_ openssl per se. Why would you need to use it with a nodejs built without ssl support though?

I don't see a good reason for that. Can you explain? Otherwise i would be rather :-1:  on this.
