From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual improvements
Date: Sat, 14 Dec 2019 16:31:38 +0000
Message-ID: <75003.c565732190@nixpkgs.nixlore.dev>
In-Reply-To: <75003@nixpkgs.nixlore.dev>
References: <75003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75003#issuecomment-565732190
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed with @aanderse on IRC, the httpd submodule probably isn't a good candidate anymore, as a lot of the boilerplate has been removed.

The abstractions section could however showcase composing multiple declarative nixos containers with similar configuration.
