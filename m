From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] pythonPackages.cherrypy: fix build
Date: Tue, 31 Mar 2020 20:34:33 +0000
Message-ID: <73432.c606859713@nixpkgs.nixlore.dev>
In-Reply-To: <73432@nixpkgs.nixlore.dev>
References: <73432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73432#issuecomment-606859713
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer This is all implied of course. I was thinking that we should not completely discourage motivated individuals from backporting fixes to the older releases. However, they should keep in mind that: first, they would need to do most of the work of proving that the changes are safe, and, second, that the EOL channels often get blocked and may not advance to the newer commits without some additional fixes to other parts of NixOS.
