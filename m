From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yakuake: 2.9.8 -> 2.9.9
Date: Thu, 17 Dec 2015 01:56:03 +0000
Message-ID: <11772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11772
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update yakuake to the latest version. 

I'm not sure why this wasn't done before: `2.9.9` is several years old.  

I don't know how to specify runtime dependency on `konsole-4`, it is no more loaded with a path to `.so`: https://github.com/Gnurou/yakuake/blob/master/app/terminal.cpp#L63

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11772
base-commit: b292e19fbddaddd4ada813965e3be3880f15fa7e
