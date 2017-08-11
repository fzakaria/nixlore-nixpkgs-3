From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: update to 60.0.3112.90 and add flags
Date: Fri, 11 Aug 2017 18:32:23 +0000
Message-ID: <27822.c321887146@nixpkgs.nixlore.dev>
In-Reply-To: <27822@nixpkgs.nixlore.dev>
References: <27822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27822#issuecomment-321887146
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this isn't backported to stable yet, and regarding the uncertainty about the altered flags: The commits are structured such that only the update commits (`chromium: x -> y`) can be cherry-picked and it should still work. fwiw
