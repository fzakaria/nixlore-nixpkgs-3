From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of obs-linuxbrowser
Date: Mon, 28 Oct 2019 20:31:07 +0000
Message-ID: <72190.c547132619@nixpkgs.nixlore.dev>
In-Reply-To: <72190@nixpkgs.nixlore.dev>
References: <72190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72190#issuecomment-547132619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duh, nothing helps fix problem quite like explaining to problem to someone else in the hope that they can fix it. :-) It turns our that using the 74.x version of CEF is all it took. :champagne: 

@GrahamcOfBorg build obs-linuxbrowser
