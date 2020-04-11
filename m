From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reportpython3.7-cherrypy-18.3.0 build failure
Date: Sat, 11 Apr 2020 12:42:22 +0000
Message-ID: <84897.c612412588@nixpkgs.nixlore.dev>
In-Reply-To: <84897@nixpkgs.nixlore.dev>
References: <84897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84897#issuecomment-612412588
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bisect and the issue accures since the update from [Python 3.7.6 to 3.7.7](https://github.com/NixOS/nixpkgs/commit/31855d74a358d57bc8e7cb97240b2076b4a74215).
