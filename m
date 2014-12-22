From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile server v4
Date: Mon, 22 Dec 2014 14:53:32 +0000
Message-ID: <5395.c67845201@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395#issuecomment-67845201
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try that, but personally I think it is not going to be that easy, seafile packages are too tightly integrated and to run it you basically want to install them into one user-writable directory and run it in there, and upgrade scripts are fun also, I would literally need to patch every other file so that paths are where I want them to be, I know that because I tried to package this server app 3times in the past, I know, looking in the code of seafile, it could be done, patch here, patch there, but when you start, it is like, how am I going to upgrade seafile with so many patches
