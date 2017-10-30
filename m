From: "vagkosFoundry" <vagkosFoundry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Mon, 30 Oct 2017 16:44:02 +0000
Message-ID: <26023.c340506514@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-340506514
X-GitHub-Login: vagkosFoundry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same problem.

my user can run `docker ps` but I cannot run 'docker-compose up' anymore. 
Suddenly I need to run as root otherwise I get 

> ERROR: Couldn't connect to Docker daemon - you might need to run `docker-machine start default`.
