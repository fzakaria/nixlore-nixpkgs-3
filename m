From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Mon, 17 Apr 2017 18:10:17 +0000
Message-ID: <6221.c294547096@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-294547096
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/24610 will make a `{build,host,target}Platform.libc` be a thing. We can use that when bootstrapping and otherwise to choose the libc.
