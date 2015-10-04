From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: make storage driver optional
Date: Sun, 04 Oct 2015 13:55:59 +0000
Message-ID: <10217.c145351771@nixpkgs.nixlore.dev>
In-Reply-To: <10217@nixpkgs.nixlore.dev>
References: <10217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10217#issuecomment-145351771
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker ah it chooses at runtime too? Didn't know. But shouldn't you be explicitly defining the storage driver instead of letting docker guessing it?
