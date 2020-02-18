From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: Added additional dependency boto3, needed for s3 cache support
Date: Tue, 18 Feb 2020 06:40:11 +0000
Message-ID: <80410.c587303321@nixpkgs.nixlore.dev>
In-Reply-To: <80410@nixpkgs.nixlore.dev>
References: <80410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80410#issuecomment-587303321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree with this. the mapproxy package doesn't require this https://github.com/mapproxy/mapproxy/blob/master/setup.py

I would just add it to this to your development environment
