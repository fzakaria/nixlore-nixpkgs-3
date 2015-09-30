From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: multiple package outputs(?) undocumented
Date: Wed, 30 Sep 2015 07:02:05 +0000
Message-ID: <10149.c144309327@nixpkgs.nixlore.dev>
In-Reply-To: <10149@nixpkgs.nixlore.dev>
References: <10149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10149#issuecomment-144309327
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `goPackages.protobuf.bin` should be enough. And yes it's happening due to multiple build outputs, happens afair in builGoPackage. The changes were made by @wkennington AFAIK he can probably explain the background and give more information.
