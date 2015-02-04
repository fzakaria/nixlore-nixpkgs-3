From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Wed, 04 Feb 2015 16:09:19 +0000
Message-ID: <6131.c72882636@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72882636
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the command-line tools installed? We only look for system libraries in /usr at the moment. I believe the pure-darwin branch will remove this dependence on the CLI tools, but I'm a bit out of the loop there.
