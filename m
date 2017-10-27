From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd comes without alsa or pulse support
Date: Fri, 27 Oct 2017 12:13:05 +0000
Message-ID: <30801.c339954470@nixpkgs.nixlore.dev>
In-Reply-To: <30801@nixpkgs.nixlore.dev>
References: <30801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30801#issuecomment-339954470
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed it. had to choose libao as output module. maybe this should be set up as default...
also my note. I will see if i can change it and add make a pr.
