From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drake-factual: init at 1.0.3
Date: Mon, 27 Nov 2017 19:05:36 +0000
Message-ID: <32121.c347290363@nixpkgs.nixlore.dev>
In-Reply-To: <32121@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121#issuecomment-347290363
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one was pretty annoying. I couldn't find any other examples of packages that build with leiningen. Leiningen installs dependencies in a local Maven cache, which is by default /var/empty/.m2. This can be changed with a variable in the project.clj file. That's what the sed command does.
