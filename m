From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Wed, 13 Nov 2019 16:16:19 +0000
Message-ID: <63489.c553474918@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-553474918
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my nixos 19.09 baloo is extremely buggy. It leads to crashes because it has a memory leak. I need to kill it manually all the time. Reseaching a bit reveals that baloo has these problems since years and many people just recommend disabling it by default. There should definately be an option for disabling it i think. Seems to be a very common usecase.
