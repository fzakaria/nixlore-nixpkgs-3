From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Wed, 02 May 2018 19:46:22 +0000
Message-ID: <39866.c386098050@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#issuecomment-386098050
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider adding these commits:
* add cc-wrapper variants for gcc8: https://github.com/dtzWill/nixpkgs/commit/9ecd2e2e04df3ee3f90a46a42685f86d23d38829
* drop self-tests patch as it doesn't apply, we'll see how things work!
https://github.com/dtzWill/nixpkgs/commit/ec4a46098c3fcd9e6abb78791cff16f66e75fdb0

(for testing purposes I made a branch that contains this as well as setting gcc8 as default: 
https://github.com/dtzWill/nixpkgs/commits/experimental/gcc8)
