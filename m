From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mixxx: 2.0.0 -> 2.1.0
Date: Thu, 19 Apr 2018 05:24:08 +0000
Message-ID: <39106.c382614111@nixpkgs.nixlore.dev>
In-Reply-To: <39106@nixpkgs.nixlore.dev>
References: <39106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39106#issuecomment-382614111
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.1 is the last version with support for qt4 ref https://github.com/mixxxdj/mixxx/pull/1526#issuecomment-374183251 so things are moving towards qt5. That being said, there seems to be an issue with qt 5.10. 

I think you make a valid point - I'll update my PR to make qt5 optional so people can at least start trying out.
