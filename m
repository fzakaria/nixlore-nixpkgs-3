From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitLab does not know how to unpack source
Date: Fri, 02 Aug 2019 20:47:53 +0000
Message-ID: <65796.c517839606@nixpkgs.nixlore.dev>
In-Reply-To: <65796@nixpkgs.nixlore.dev>
References: <65796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65796#issuecomment-517839606
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I can confirm that this would fix the issue (i've had it before). 
Eventually it would be nice if `fetchFromGitLab` could url encode `rev`.
