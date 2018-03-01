From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Thu, 01 Mar 2018 21:42:17 +0000
Message-ID: <31027.c369740652@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-369740652
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll check today. Since I was compiling tensorflowWithCuda from scratch. However I have a question about automated deployment. With cudnn requiring manual download and nix store add. Is it possible for me to have the file already downloaded and then write a nix expression overriding cudnn so it just uses the one I have locally on the system?
