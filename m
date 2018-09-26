From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Wed, 26 Sep 2018 12:45:46 +0000
Message-ID: <47173.c424701629@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424701629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, packages should not rely on global state. If they do, fix should be attempted first. See deadbeef, for an example how to how to use plug-ins without global state.
