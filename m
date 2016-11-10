From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 22:35:48 +0000
Message-ID: <20317.c259828238@nixpkgs.nixlore.dev>
In-Reply-To: <20317@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#issuecomment-259828238
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a peak and the program assumes that the resources are relative to the current working directory. The correct solution would be to modify upstream so that the resource path can be configured at build time, this way the program can be installed.
