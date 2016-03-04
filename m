From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java program: Init.
Date: Fri, 04 Mar 2016 01:03:49 +0000
Message-ID: <13661.c192043557@nixpkgs.nixlore.dev>
In-Reply-To: <13661@nixpkgs.nixlore.dev>
References: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661#issuecomment-192043557
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edwtjo 

This is one way to do it. Another would be to check for the presence of a jdk in the system profile, and unconditionally add it to the environment in that case. And there may be better ways that wouldn't occur to me. Is it possible to set NixOS variables like this from the package itself?

Thoughts?
