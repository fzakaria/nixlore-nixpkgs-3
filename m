From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 12:24:56 +0000
Message-ID: <82753.c600042213@nixpkgs.nixlore.dev>
In-Reply-To: <82753@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#issuecomment-600042213
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just implementing the module for it, becaus I probably have to change the migrate script for that. The proplem I have is how to escape '' in a '' ... '' block?

I found this solution, but it seems ugly: '${""}'
