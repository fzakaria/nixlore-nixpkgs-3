From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Fri, 07 Dec 2018 19:36:03 +0000
Message-ID: <33599.c445341859@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-445341859
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great! Do we have info on how many packages have failing tests? Could we discuss enabling this by default?

Unfortunately something we'll run into that I haven't seen addressed in this issue is flakey tests. Sometimes they work, sometimes they don't. Certainly mitigated by the lack of networking but will probably happen anyway.
