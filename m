From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker container can't connect to internet
Date: Sat, 26 Mar 2016 00:29:11 +0000
Message-ID: <14200.c201614338@nixpkgs.nixlore.dev>
In-Reply-To: <14200@nixpkgs.nixlore.dev>
References: <14200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14200#issuecomment-201614338
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Thanks!
Setting `virtualisation.docker.socketActivation = false;` and restarting docker unit solved the problem.
