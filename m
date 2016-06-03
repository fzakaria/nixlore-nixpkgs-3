From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Seafile: service and refactor
Date: Fri, 03 Jun 2016 08:37:28 +0000
Message-ID: <15900.c223522842@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900#issuecomment-223522842
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cornu can you make separate commits for each package. 
With the Python packages you will most likely have to explicitly disable tests with `doCheck = false;` because Django packages often don't come with tests, and when they do, they typically don't run out of the box and are hard to set up.
