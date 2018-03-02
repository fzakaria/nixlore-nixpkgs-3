From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Fri, 02 Mar 2018 21:59:18 +0000
Message-ID: <36229.c370064868@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370064868
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additinally, with https://github.com/NixOS/nixpkgs/issues/36226 I don't think there is any more reason for `somePkg ? null`. I mean, it isn't like we're using packages in nixpkgs in a smaller package set, right?.
