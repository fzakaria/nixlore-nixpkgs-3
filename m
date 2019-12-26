From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Thu, 26 Dec 2019 17:36:31 +0000
Message-ID: <76444.c569098926@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-569098926
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The docker rm commands also seem kind of redundant because it uses docker run --rm.

+1, agree

> they do mention that reload isn't implemented because docker containers might not respond

we can try =)
