From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-bin: init at 3.3.0.1492
Date: Mon, 11 Feb 2019 10:11:55 +0000
Message-ID: <55558.c462275031@nixpkgs.nixlore.dev>
In-Reply-To: <55558@nixpkgs.nixlore.dev>
References: <55558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55558#issuecomment-462275031
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have no idea how to build this from source :(

even for the `bin` version i have some questions:
~~1. it comes with `jre` shipped, i guess i should instead propagate jre?~~
2. it has some config, should i make it a service where you can configure it?
