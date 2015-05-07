From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ARM changes for the Jetson TK1 (and other multiplatform boards)
Date: Thu, 07 May 2015 13:01:16 +0000
Message-ID: <7740.c99856504@nixpkgs.nixlore.dev>
In-Reply-To: <7740@nixpkgs.nixlore.dev>
References: <7740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7740#issuecomment-99856504
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I encountered was the requirement to supply LOADADDR in "make uImage" building linux. It seems that you didn't need that. Is that the case? Do you use "make uImage"?
