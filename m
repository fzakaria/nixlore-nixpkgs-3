From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Tue, 18 Feb 2020 18:10:16 +0000
Message-ID: <80272.c587598181@nixpkgs.nixlore.dev>
In-Reply-To: <80272@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#issuecomment-587598181
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just telling users to set some option if they want to use startx as root was not a very good solution, so I somewhat hackily fixed the log location of xorg-server which understandably requires quite a rebuild and that probably isn't ideal.

I have a solution that would not require that rebuild and would work almost as well but isn't as clean; should I go with that instead?
