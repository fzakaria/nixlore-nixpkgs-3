From: "addcninblue" <addcninblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-Taskserver: CA setup not done or incomplete
Date: Tue, 19 May 2020 02:19:36 +0000
Message-ID: <88097.c630537539@nixpkgs.nixlore.dev>
In-Reply-To: <88097@nixpkgs.nixlore.dev>
References: <88097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88097#issuecomment-630537539
X-GitHub-Login: addcninblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I eventually fixed it by chmod'ing the certificates and running the nixos-taskserver as root; unsure if this is a bug or is intended behavior, but marking as closed for the time being.
