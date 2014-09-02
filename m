From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When go-1.3 is installed, cannot use godoc
Date: Tue, 02 Sep 2014 19:19:53 +0000
Message-ID: <3930.c54203422@nixpkgs.nixlore.dev>
In-Reply-To: <3930@nixpkgs.nixlore.dev>
References: <3930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3930#issuecomment-54203422
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the whole story for installing extra Go tools (like gocover) is really miserable on NixOS. We should either provide Go with all the bells and whistles by default, or do research into how to allow the bells and whistles to be separately and individually installed later. I'm fine with either solution, I just want to be able to do my coverage tests.
