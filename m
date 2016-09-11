From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 1.10.3 -> 1.12.1
Date: Sun, 11 Sep 2016 18:07:46 +0000
Message-ID: <18481.c246194450@nixpkgs.nixlore.dev>
In-Reply-To: <18481@nixpkgs.nixlore.dev>
References: <18481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18481#issuecomment-246194450
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i have additionaly added extra build output called `client`, that has only client binary, without all the dependencies that daemon needs. This is for installations where you only need a client (docker swarm). And some other minor improvements. If you want you can rereview docker expression. Thanks!
