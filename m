From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Proper separation between build and runtime outputs
Date: Sat, 29 Mar 2014 20:50:41 +0000
Message-ID: <2063.c39008592@nixpkgs.nixlore.dev>
In-Reply-To: <2063@nixpkgs.nixlore.dev>
References: <2063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2063#issuecomment-39008592
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree about boilerplate, that is why I suggest to create some "mkLibDerivation" which will hide it from user. But to suggest something I need to provide some prototype code, which I can't write until I package some packages splitting them manually to see how to fit it into nixpkgs. For instance now I am trying to do same trick with cmake based project
