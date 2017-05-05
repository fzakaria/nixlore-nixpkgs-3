From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 18:02:07 +0000
Message-ID: <24314.c299534291@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299534291
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clearly something wrong is happening because it is entirely valid to have non-existent pathes in $PATH in fish.
