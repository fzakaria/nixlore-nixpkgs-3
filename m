From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Wed, 08 Jan 2020 03:04:55 +0000
Message-ID: <73764.r339624726@nixpkgs.nixlore.dev>
In-Reply-To: <73764@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#pullrequestreview-339624726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could also use `install -DmXXX [sources] -t dest` to greatly simplify a lot of this installation logic (it will create parent directories for you)
