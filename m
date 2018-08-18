From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molden: 5.7 -> 5.8.2
Date: Sat, 18 Aug 2018 18:32:47 +0000
Message-ID: <45303.c414077851@nixpkgs.nixlore.dev>
In-Reply-To: <45303@nixpkgs.nixlore.dev>
References: <45303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45303#issuecomment-414077851
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the makefile: it turns on the "extension target" on  if the detected OS is 'Ubuntu'. 
I simply removed it. That feature, that it tries to register extension is new.
