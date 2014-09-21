From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 21 Sep 2014 20:06:14 +0000
Message-ID: <3995.c56310812@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-56310812
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu, I guess it depends on how strongly @nbp feels about using configFile instead of configText (I haven't gotten any feedback on my last message). I was actually not expecting any issue with _that_ commit, rather I made this pull mostly for getting feedback on the removal of the services.samba.defaultShare option. (In hindsight, I should have made two different pulls.)
