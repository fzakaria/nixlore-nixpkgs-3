From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: forget references to build inputs
Date: Fri, 15 Apr 2016 17:43:52 +0000
Message-ID: <14731.c210561155@nixpkgs.nixlore.dev>
In-Reply-To: <14731@nixpkgs.nixlore.dev>
References: <14731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14731#issuecomment-210561155
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one proves that closure-size really helps (120M won thanks to removing boost-dev from the dependencies).
Closure size shrinked from 496M to 218M (new size is 43% of old size) !
Thanks @vcunat :)
