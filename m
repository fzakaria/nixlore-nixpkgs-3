From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Wed, 29 Jan 2020 12:53:58 +0000
Message-ID: <78351.c579742532@nixpkgs.nixlore.dev>
In-Reply-To: <78351@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#issuecomment-579742532
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for the info. But I want to integrate NixOS into the existing network which is out of my control and using pbis there. uid inconsistency cause inconvenience with `rsync`, `ls` from container host, etc.
I've worked hard to avoid pbis and I'm still willing to migrate to any solution if it won't break.
