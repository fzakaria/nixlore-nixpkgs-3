From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mupen64plus fails to build on 16.03
Date: Sun, 10 Apr 2016 13:54:58 +0000
Message-ID: <14569.c207988941@nixpkgs.nixlore.dev>
In-Reply-To: <14569@nixpkgs.nixlore.dev>
References: <14569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14569#issuecomment-207988941
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like fallout from the switch to gcc5. Pushed a work-around at 9a55b76db1a00dd735ab82b1c7c030ee6705ca89, will add it to the release as well.
