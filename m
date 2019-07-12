From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Fri, 12 Jul 2019 04:39:45 +0000
Message-ID: <64614.c510741918@nixpkgs.nixlore.dev>
In-Reply-To: <64614@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#issuecomment-510741918
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm exited. There was a lot I've learned until now in this little update.
@worldofpeace: Thank you very much for your assistance.

I'm glad you're excited. It's a secret that most nixpkgs reviewers are little mentors :smile: 

In the push I fixed a little tricky thing where we have to manually update the `sys` module
to have that fix, since the bug came from there too.
