From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: refactor & fix youtube-dl support
Date: Thu, 28 May 2015 13:45:19 +0000
Message-ID: <8040.c106316428@nixpkgs.nixlore.dev>
In-Reply-To: <8040@nixpkgs.nixlore.dev>
References: <8040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8040#issuecomment-106316428
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu 
Just a heads up that the changes to ffmpeg (#8038) are also need for this to work since I enable networking support in the default build.
