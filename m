From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inotify.max_user_instances default very low for using containers
Date: Tue, 09 Feb 2021 07:01:07 +0000
Message-ID: <36214.c775719571@nixpkgs.nixlore.dev>
In-Reply-To: <36214@nixpkgs.nixlore.dev>
References: <36214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36214#issuecomment-775719571
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this limit with docker, so I figured it would be easy enough to throw up a PR for that: #112472
