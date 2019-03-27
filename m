From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix futhark build on Darwin
Date: Wed, 27 Mar 2019 22:53:02 +0000
Message-ID: <53523.c477377477@nixpkgs.nixlore.dev>
In-Reply-To: <53523@nixpkgs.nixlore.dev>
References: <53523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53523#issuecomment-477377477
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Darwin and it does work for me, I was just asking if it was different for you.

The wrapper isn't needed on Darwin. There's no ocl-icd and everything should be available through OpenCL.framework.
