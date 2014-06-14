From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 07:36:30 +0000
Message-ID: <2821.c46081019@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46081019
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 
But the user needs a sensible, declarative tool to manage the uid registry in a reproducable fashion. And if NixOS knows about the uids, we can notice conflicts automatically.

I don't think mutableUsers = false breaks modularity, as I described above. Can you explain why you think it does that?
