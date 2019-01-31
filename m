From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use Racket's OpenGL FFI
Date: Thu, 31 Jan 2019 17:14:54 +0000
Message-ID: <52990.c459427340@nixpkgs.nixlore.dev>
In-Reply-To: <52990@nixpkgs.nixlore.dev>
References: <52990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52990#issuecomment-459427340
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The answer is yes. I will add `libGL` and `libGLU` to racket's lib dependencies.
