From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv; update to 1.13.9.5439
Date: Tue, 16 Oct 2018 09:29:28 +0000
Message-ID: <48506.c430168127@nixpkgs.nixlore.dev>
In-Reply-To: <48506@nixpkgs.nixlore.dev>
References: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506#issuecomment-430168127
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the plugin stuff that is not backward/reverse compatible? I had tried upgrading to your rewritten module, and then removing your changes and Plex was still able to startup normally and had my library contents. Otherwise, I'm not sure I understand the problem.
