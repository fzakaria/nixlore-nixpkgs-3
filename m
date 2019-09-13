From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Fri, 13 Sep 2019 07:39:31 +0000
Message-ID: <68628.c531134364@nixpkgs.nixlore.dev>
In-Reply-To: <68628@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#issuecomment-531134364
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test cases are disabled because 
Dependency list is huge.
https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
There are security issues with package Riak
https://github.com/NixOS/nixpkgs/issues/33876
https://github.com/NixOS/nixpkgs/pull/56480
