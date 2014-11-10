From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Mon, 10 Nov 2014 10:16:12 +0000
Message-ID: <3491.c62364818@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-62364818
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan `tzinfo-data` is an example. It's pretty much only necessary on windows, all other platforms already ship with the required timezone data. This is why e.g. huginn has the following line in its Gemfile:

```
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw]
```
