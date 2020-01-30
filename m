From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress Package is vastly behind, update.sh just creates empty game.json file
Date: Thu, 30 Jan 2020 19:15:10 +0000
Message-ID: <78791.c580409790@nixpkgs.nixlore.dev>
In-Reply-To: <78791@nixpkgs.nixlore.dev>
References: <78791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78791#issuecomment-580409790
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the script, it will try to parse to find the version but website format has changed, you can also pass a version, and that will work `update.sh 0.47.01`
