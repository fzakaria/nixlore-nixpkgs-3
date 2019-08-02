From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitLab does not know how to unpack source
Date: Fri, 02 Aug 2019 22:16:19 +0000
Message-ID: <65796.c517859529@nixpkgs.nixlore.dev>
In-Reply-To: <65796@nixpkgs.nixlore.dev>
References: <65796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65796#issuecomment-517859529
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should check if it's already url encoded. Should be fine to do this.
