From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.3.1 -> 2.5.1
Date: Fri, 08 Mar 2019 16:58:24 +0000
Message-ID: <57064.c470999676@nixpkgs.nixlore.dev>
In-Reply-To: <57064@nixpkgs.nixlore.dev>
References: <57064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57064#issuecomment-470999676
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey just a heads up. In the 2.3.1 the default sheets were excluded so i wanted to remain consistent. 
The rationale is that a user cannot append or edit those sheets using `cheat -e foo` because they will be readonly in the store. 
I think a good solution might be issuing a message when the program is installed to let folks know to redirect their cheat path to something local, `.local/share/cheat` for instance, or to put the default sheets there as a sane default. 

In any case thank you for raising the issue. I appreciate it :)
