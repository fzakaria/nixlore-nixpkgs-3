From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tigervnc: unbreak the build (and add tests)
Date: Thu, 23 Apr 2020 06:15:39 +0000
Message-ID: <85124.c618201271@nixpkgs.nixlore.dev>
In-Reply-To: <85124@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124#issuecomment-618201271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the vncserver fix itself into 4fb8fab4d6949fd1f499d0e5a312f8827dadda98
and backported it to 20.03 in 0321ceaf44fb4cee884f99a0f514991b363db5aa
